; loop_test.ll — returns final value of %i after loop

define i32 @main() {
entry:
  %A = alloca i32, align 4
  br label %loop

loop:                                             ; preds = %loop, %entry
  %i = phi i32 [0, %entry], [%repl_next, %loop]
  %const = add i32 42, 0
  %use = add i32 %i, %const
  store i32 %use, ptr %A, align 4
  %next = add i32 %i, 1
  %cond = icmp slt i32 %next, 10
  %repl_next = add i32 %i, 1
  br i1 %cond, label %loop, label %exit

exit:                                             ; preds = %loop
  %result = add i32 %i, 0
  ret i32 %result
}
