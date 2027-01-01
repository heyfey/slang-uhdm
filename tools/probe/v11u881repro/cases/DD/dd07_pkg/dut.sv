package pk;
  parameter P = 5;
  parameter P = 7;
endpackage

module top;
  localparam Q = pk::P;
endmodule
