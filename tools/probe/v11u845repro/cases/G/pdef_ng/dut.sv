module sub (input logic [7:0] a [4]);
endmodule

module top (input logic [7:0] x, y, input logic s);
  sub u (.a('{default: 8'h3C}));
endmodule
