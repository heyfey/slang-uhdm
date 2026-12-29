module top;
  int i; logic c; int a[2];
  task B;
    randcase 1: disable B; endcase
  endtask
  initial B;
endmodule
