module top;
  int i; logic c; int a[2];
  initial fork : B
    while (c) disable B;
  join
endmodule
