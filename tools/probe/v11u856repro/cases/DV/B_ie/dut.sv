module top;
  int i; logic c; int a[2];
  initial begin : B
    if (c) i = 1; else disable B;
  end
endmodule
