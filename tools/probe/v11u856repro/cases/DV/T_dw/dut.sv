module top;
  int i; logic c; int a[2];
  task B;
    do disable B; while (c);
  endtask
  initial B;
endmodule
