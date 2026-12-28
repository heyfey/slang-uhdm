module sub (input logic [7:0] b);
endmodule

module top (input logic [7:0] x, y, input logic s);
  sub u (.b('{default: 1'b1}));
endmodule
