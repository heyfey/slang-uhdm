// a binary literal wider than 64 bits: BIN of its written digits
module top(input logic a);
  foo #(.W(65'b10000000000000000000000000000000000000000000000000000000000000000)) u1(.x(a));
endmodule
