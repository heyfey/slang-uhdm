module top;
  int i; logic c; int a[2];
  initial fork : B
    fork disable B; join
  join
endmodule
