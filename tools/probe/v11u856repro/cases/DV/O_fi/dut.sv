module top;
  int i; logic c; int a[2];
  initial begin : B
    #5 i = 1;
  end
  initial begin : O
    for (int k = 0; k < 2; k++) if (c) disable B;
  end
endmodule
