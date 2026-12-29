module top;
  int i; logic c; int a[2];
  initial begin : B
    wait (c) disable B;
  end
endmodule
