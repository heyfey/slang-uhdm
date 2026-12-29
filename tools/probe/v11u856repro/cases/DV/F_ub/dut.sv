module top;
  int i; logic c; int a[2];
  initial fork : B
    begin disable B; end
  join
endmodule
