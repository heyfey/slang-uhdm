module top(output logic [7:0] o);
  parameter P = 'h1f;
  localparam RD = P;
  always_comb o = RD;
endmodule
