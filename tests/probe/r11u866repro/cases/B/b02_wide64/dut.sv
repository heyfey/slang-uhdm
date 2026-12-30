// the pair of b01: a 64-bit binary literal (the base's integer form)
module top(input logic a);
  foo #(.W(64'b1111111111111111111111111111111111111111111111111111111111111111)) u1(.x(a));
endmodule
