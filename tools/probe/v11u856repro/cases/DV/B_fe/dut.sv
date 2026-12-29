module top;
  int i; logic c; int a[2];
  initial begin : B
    foreach (a[k]) disable B;
  end
endmodule
