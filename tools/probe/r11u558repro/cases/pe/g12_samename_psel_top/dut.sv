module top(.A(A[2:1]), o);
  input [3:0] A;
  output o;
  assign o = ^A;
endmodule
