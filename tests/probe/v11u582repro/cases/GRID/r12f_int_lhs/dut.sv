module top (output logic [31:0] q);
  localparam real P = 3.5;
  int a;
  assign a = P;
  assign q = a;
endmodule
