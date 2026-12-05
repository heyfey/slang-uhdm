module top (output logic [31:0] q);
  localparam real P = 3.0;
  logic [31:0] a;
  assign a = P;
  assign q = 0;
endmodule
