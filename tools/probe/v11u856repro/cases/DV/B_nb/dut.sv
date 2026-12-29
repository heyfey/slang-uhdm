module top;
  int i; logic c; int a[2];
  initial begin : B
    begin : N2 disable B; end
  end
endmodule
