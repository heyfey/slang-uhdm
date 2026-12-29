module top;
  int i; logic c; int a[2];
  initial fork : B
    @(c) disable B;
  join
endmodule
