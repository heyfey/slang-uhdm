module top (output logic [31:0] q);
  localparam real P = 3.0;
  bit [3:0] a;
  assign a = P;
  assign q = a;
endmodule
