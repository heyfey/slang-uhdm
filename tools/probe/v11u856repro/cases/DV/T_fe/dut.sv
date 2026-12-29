module top;
  int i; logic c; int a[2];
  task B;
    foreach (a[k]) disable B;
  endtask
  initial B;
endmodule
