module top (output logic [31:0] q);
  localparam real P = 1.0e10;
  shortreal a;
  assign a = P;
  assign q = 0;
endmodule
