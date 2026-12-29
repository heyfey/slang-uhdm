module top;
  int i; logic c; int a[2];
  initial fork : B
    if (c) i = 1; else disable B;
  join
endmodule
