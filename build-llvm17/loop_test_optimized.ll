; ModuleID = '<stdin>'
source_filename = "<stdin>"

define i32 @main() {
entry:
  %A = alloca i32, align 4
  br label %loop

loop:                                             ; preds = %loop, %entry
  %i = phi i32 [ 0, %entry ], [ %repl_repl_next, %loop ]
  %const = add i32 42, 0
  %use = add i32 %i, %const
  store i32 %use, ptr %A, align 4
  %repl_next1 = add i32 %i, 1
  %cond = icmp slt i32 %repl_next1, 10
  %repl_repl_next = add i32 %i, 1
  br i1 %cond, label %loop, label %exit

exit:                                             ; preds = %loop
  %result = add i32 %i, 0
  ret i32 %result
}
