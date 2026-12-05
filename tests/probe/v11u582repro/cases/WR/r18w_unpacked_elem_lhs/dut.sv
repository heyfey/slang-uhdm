module top (output logic [31:0] q);
  localparam real P = 3.0;
  logic [7:0] a [2];
  assign a[0] = P;
  assign a[1] = 0;
  assign q = a[0];
endmodule
