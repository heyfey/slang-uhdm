module top;
  int i; logic c; int a[2];
  initial fork : B
    begin : N2 disable B; end
  join
endmodule
