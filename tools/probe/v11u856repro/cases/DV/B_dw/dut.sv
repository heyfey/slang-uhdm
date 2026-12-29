module top;
  int i; logic c; int a[2];
  initial begin : B
    do disable B; while (c);
  end
endmodule
