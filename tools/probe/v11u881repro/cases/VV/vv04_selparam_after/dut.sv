module top;
  parameter [BMSB:BLSB] B = A[23:20];
  parameter A = 32'h12345678;
  parameter BLSB = A[16+:4];
  parameter BMSB = A[7:4];
endmodule
