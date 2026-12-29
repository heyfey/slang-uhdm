module top;
  int i; logic c; int a[2];
  task B;
    repeat (2) disable B;
  endtask
  initial B;
endmodule
