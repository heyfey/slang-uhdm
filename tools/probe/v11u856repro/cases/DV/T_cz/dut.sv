module top;
  int i; logic c; int a[2];
  task B;
    casez (i) 0: disable B; endcase
  endtask
  initial B;
endmodule
