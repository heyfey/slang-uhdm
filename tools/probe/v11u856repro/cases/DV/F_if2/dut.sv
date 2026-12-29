module top;
  int i; logic c; int a[2];
  initial fork : B
    if (c) for (int k = 0; k < 2; k++) disable B;
  join
endmodule
