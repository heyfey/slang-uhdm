module sub(input logic [31:0] data);
endmodule

module top;
  sub u0(.data('{default:'0}));
endmodule
