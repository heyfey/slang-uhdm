module top(output logic [7:0] o);
  parameter P = 'h1f;
  localparam A = P;
  localparam B = A;
  localparam C = B;
  assign o = B;
endmodule
