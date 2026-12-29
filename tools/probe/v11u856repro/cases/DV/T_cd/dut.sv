module top;
  int i; logic c; int a[2];
  task B;
    case (i) default: disable B; endcase
  endtask
  initial B;
endmodule
