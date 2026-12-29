module top;
  int i; logic c; int a[2];
  task B;
    if (c) i = 1; else disable B;
  endtask
  initial B;
endmodule
