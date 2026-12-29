module top;
  int i; logic c; int a[2];
  initial begin : B
    @(c) disable B;
  end
endmodule
