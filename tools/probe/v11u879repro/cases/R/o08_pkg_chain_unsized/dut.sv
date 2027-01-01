package pk;
  parameter P = 'h1f;
  localparam A = P;
endpackage
module top;
  localparam B = pk::A;
  localparam C = pk::P;
endmodule
