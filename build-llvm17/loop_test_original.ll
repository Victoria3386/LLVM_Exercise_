define void @test_loop(i32* %A) {
entry:
  br label %loop

loop:
  %i = phi i32 [0, %entry], [%next, %loop]
  %const = add i32 42, 0
  %use = add i32 %i, %const
  store i32 %use, i32* %A
  %next = add i32 %i, 1
  %cond = icmp slt i32 %next, 10
  br i1 %cond, label %loop, label %exit

exit:
  ret void
}
