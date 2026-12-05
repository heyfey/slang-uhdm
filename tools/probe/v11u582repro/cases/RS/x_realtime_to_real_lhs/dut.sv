module top (output logic [31:0] q);
  localparam realtime P = 1.0e10;
  real a;
  assign a = P;
  assign q = 0;
endmodule
