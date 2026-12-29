module top;
  int i; logic c; int a[2];
  initial begin : B
    #5 i = 1;
  end
  initial begin : O
    casez (i) 0: disable B; endcase
  end
endmodule
