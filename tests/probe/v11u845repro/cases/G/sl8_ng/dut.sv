module sub (input logic [7:0] b);
endmodule

module top (input logic [7:0] x, y);
  sub u (.b({<<8{x}}));
endmodule
