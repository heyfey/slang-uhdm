module top(output real o);
  parameter real p = 1.0/0.0;
  parameter logic [3:0] v = 10/0;
  parameter int k = 3;
  assign o = p + v + k;
endmodule
