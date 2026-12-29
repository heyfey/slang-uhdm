module top;
  int i; logic c; int a[2];
  task B;
    fork disable B; join_none
  endtask
  initial B;
endmodule
