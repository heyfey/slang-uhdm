module top;
  int i; logic c; int a[2];
  initial fork : B
    randcase 1: disable B; endcase
  join
endmodule
