module top (output logic [31:0] q);
  localparam real P = 3.5;
  shortreal a;
  assign a = P;
  assign q = 0;
endmodule
