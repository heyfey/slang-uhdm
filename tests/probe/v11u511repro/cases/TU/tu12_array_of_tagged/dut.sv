module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u arr [2];
  initial arr[1] = tagged b 8'd1;
endmodule
