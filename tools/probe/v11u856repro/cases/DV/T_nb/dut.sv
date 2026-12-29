module top;
  int i; logic c; int a[2];
  task B;
    begin : N2 disable B; end
  endtask
  initial B;
endmodule
