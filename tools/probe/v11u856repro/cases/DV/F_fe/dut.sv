module top;
  int i; logic c; int a[2];
  initial fork : B
    foreach (a[k]) disable B;
  join
endmodule
