module sub (input logic [7:0] a [4]);
endmodule

module top (input logic [7:0] x, y);
  sub u (.a('{default: '0}));
endmodule
