module top (output logic [31:0] q);
  localparam real P = 3.0;
  shortreal a, b;
  assign a = P;
  assign b = P;
  assign q = 0;
endmodule
