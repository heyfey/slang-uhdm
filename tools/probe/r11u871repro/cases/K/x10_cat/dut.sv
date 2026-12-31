module top;
  parameter A = {2'b01, 2'b10};
  parameter B1 = A;
  parameter int B2 = A;
  parameter [7:0] B3 = A;
  parameter logic [7:0] B4 = A;
endmodule
