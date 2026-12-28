module sub(input logic [31:0] data [3:0]);
endmodule

module top;
  parameter P = 0;
  sub u0(.data('{default:P}));
endmodule
