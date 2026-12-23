class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
`ifdef NOPE
typedef B#(2) A;
`else
typedef B#(3) A2;
`endif
typedef B#(4) Z;
module top;
  A2 u;
  Z v;
endmodule
