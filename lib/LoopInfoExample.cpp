#include "llvm/IR/Function.h"
#include "llvm/IR/PassManager.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Analysis/LoopInfo.h"
#include "llvm/Support/raw_ostream.h"

using namespace llvm;

// Helper function to print loop metadata
static void printLoopInfo(Loop *L, int indent = 2) {
  std::string pad(indent, ' ');
  errs() << pad << "Loop header: ";
  L->getHeader()->printAsOperand(errs(), false);
  errs() << "\n";

  if (BasicBlock *Preheader = L->getLoopPreheader())
    errs() << pad << "  Preheader: " << Preheader->getName() << "\n";

  if (BasicBlock *Latch = L->getLoopLatch())
    errs() << pad << "  Latch: " << Latch->getName() << "\n";

  errs() << pad << "  Depth: " << L->getLoopDepth() << "\n";

  for (Loop *SubL : L->getSubLoops()) {
    errs() << pad << "  Nested loop:\n";
    printLoopInfo(SubL, indent + 4);
  }
}

namespace {
struct LoopInfoExample : public PassInfoMixin<LoopInfoExample> {
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &AM) {
    errs() << "Analyzing function: " << F.getName() << "\n";

    LoopInfo &LI = AM.getResult<LoopAnalysis>(F);
    for (Loop *L : LI) {
      printLoopInfo(L);
    }

    return PreservedAnalyses::all();
  }
};
} // namespace

// Register pass plugin
llvm::PassPluginLibraryInfo getLoopInfoExamplePluginInfo() {
  return {
    LLVM_PLUGIN_API_VERSION, "loop-info-example", LLVM_VERSION_STRING,
    [](PassBuilder &PB) {
      PB.registerPipelineParsingCallback(
        [](StringRef Name, FunctionPassManager &FPM,
           ArrayRef<PassBuilder::PipelineElement>) {
          if (Name == "loop-info-example") {
            FPM.addPass(LoopInfoExample());
            return true;
          }
          return false;
        });
    }
  };
}

extern "C" LLVM_ATTRIBUTE_WEAK ::llvm::PassPluginLibraryInfo
llvmGetPassPluginInfo() {
  return getLoopInfoExamplePluginInfo();
}

