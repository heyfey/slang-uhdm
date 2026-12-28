module sub(input logic [31:0] data [3:0]);
endmodule

module top;
  sub u0(.data('{1, 2, 3, 4}));
endmodule
