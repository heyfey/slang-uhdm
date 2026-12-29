module top;
  int i; logic c; int a[2];
  initial fork : B
    #1 disable B;
  join
endmodule
