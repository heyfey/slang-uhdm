// a wide binary literal with z digits, kept as written (YosysTests
// equiv_simple_fsm)
module top(input logic a);
  foo #(.W(70'b1zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz)) u1(.x(a));
endmodule
