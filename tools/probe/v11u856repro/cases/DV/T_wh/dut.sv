module top;
  int i; logic c; int a[2];
  task B;
    while (c) disable B;
  endtask
  initial B;
endmodule
