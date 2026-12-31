// a comment before the extern
`define V 1
extern module m(input [`V:0] a);
module top;
  m i(.a(2'b0));
endmodule
