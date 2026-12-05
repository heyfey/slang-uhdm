module top (output logic [31:0] q);
  localparam realtime P = 1.0e10;
  logic [39:0] a;
  assign a = P;
  assign q = a[31:0];
endmodule
