module top;
  int i; logic c; int a[2];
  initial fork : B
    wait (c) disable B;
  join
endmodule
