module top;
  int i; logic c; int a[2];
  initial fork : B
    do disable B; while (c);
  join
endmodule
