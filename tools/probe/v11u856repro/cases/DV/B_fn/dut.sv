module top;
  int i; logic c; int a[2];
  initial begin : B
    fork disable B; join_none
  end
endmodule
