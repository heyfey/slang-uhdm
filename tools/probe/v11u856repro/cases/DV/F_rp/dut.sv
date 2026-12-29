module top;
  int i; logic c; int a[2];
  initial fork : B
    repeat (2) disable B;
  join
endmodule
