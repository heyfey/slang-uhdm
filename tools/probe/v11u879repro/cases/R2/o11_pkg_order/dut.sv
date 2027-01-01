package pk;
  localparam B = A;
  localparam A = 'h1f;
endpackage
module top;
  localparam C = pk::B;
endmodule
