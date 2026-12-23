module top (output logic [31:0] q);
  localparam P = 3.0;
  real a;
  assign a = P;
  assign q = 0;
endmodule
