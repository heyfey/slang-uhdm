module top;
  int i; logic c; int a[2];
  initial fork : B
    for (int k = 0; k < 2; k++) if (c) disable B;
  join
endmodule
