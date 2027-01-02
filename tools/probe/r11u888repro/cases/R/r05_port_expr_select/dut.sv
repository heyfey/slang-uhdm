module dummy (.A(A[2:1]));
  input [2:1] A;
endmodule
module t;
  reg [2:0] A;
  dummy u(A[1:0]);
endmodule
