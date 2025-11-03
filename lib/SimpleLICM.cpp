#include "llvm/IR/Function.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/Dominators.h"
#include "llvm/Pass.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Analysis/LoopAnalysisManager.h"
#include "llvm/Analysis/LoopInfo.h"
#include "llvm/Analysis/ScalarEvolution.h"
#include "llvm/Transforms/Utils/BasicBlockUtils.h"
#include "llvm/Analysis/ValueTracking.h"

using namespace llvm;

struct SimpleLICM : public PassInfoMixin<SimpleLICM> {
  PreservedAnalyses run(Loop &L, LoopAnalysisManager &AM,
                        LoopStandardAnalysisResults &AR,
                        LPMUpdater &) {
    DominatorTree &DT = AR.DT;
    ScalarEvolution &SE = AR.SE;

    BasicBlock *Preheader = L.getLoopPreheader();
    if (!Preheader) {
      errs() << "No preheader, skipping loop\n";
      return PreservedAnalyses::all();
    }

    SmallPtrSet<Instruction *, 8> InvariantSet;
    SmallVector<Instruction *, 32> Worklist;

    // Step 1: Collect all instructions in the loop
    for (BasicBlock *BB : L.blocks()) {
      for (Instruction &I : *BB) {
        Worklist.push_back(&I);
      }
    }

    // Step 2: Check each instruction for invariance
    for (Instruction *I : Worklist) {
      errs() << "Checking:   " << *I << "\n";

      if (isa<PHINode>(I)) continue;
      if (I->mayReadOrWriteMemory()) continue;

      bool AllOperandsInvariant = true;
      for (Use &U : I->operands()) {
        if (Instruction *OpInst = dyn_cast<Instruction>(U)) {
          if (!L.isLoopInvariant(OpInst)) {
            AllOperandsInvariant = false;
            break;
          }
        }
      }

      if (AllOperandsInvariant && !I->isTerminator()) {
        errs() << "Invariant candidate:   " << *I << "\n";
        InvariantSet.insert(I);
      }
    }

    // Step 3: Hoist invariant instructions
    for (Instruction *I : InvariantSet) {
  if (isa<PHINode>(I)) continue;
  if (I->mayReadOrWriteMemory()) continue;

  if (isSafeToSpeculativelyExecute(I) && dominatesAllLoopExits(I, &L, DT)) {
    errs() << "Hoisting:   " << *I << "\n";
    I->moveBefore(Preheader->getTerminator());
  }
}

    return PreservedAnalyses::none();
  }

  bool dominatesAllLoopExits(Instruction *I, Loop *L, DominatorTree &DT) {
    SmallVector<BasicBlock *, 8> ExitBlocks;
    L->getExitBlocks(ExitBlocks);
    for (BasicBlock *EB : ExitBlocks) {
      if (!DT.dominates(I->getParent(), EB))
        return false;
    }
    return true;
  }
};

llvm::PassPluginLibraryInfo getSimpleLICMPluginInfo() {
  return {LLVM_PLUGIN_API_VERSION, "simple-licm", LLVM_VERSION_STRING,
          [](PassBuilder &PB) {
            PB.registerPipelineParsingCallback(
                [](StringRef Name, LoopPassManager &LPM,
                   ArrayRef<PassBuilder::PipelineElement>) {
                  if (Name == "simple-licm") {
                    LPM.addPass(SimpleLICM());
                    return true;
                  }
                  return false;
                });
          }};
}

extern "C" LLVM_ATTRIBUTE_WEAK ::llvm::PassPluginLibraryInfo
llvmGetPassPluginInfo() {
  return getSimpleLICMPluginInfo();
}
