
module top(output real o);
  parameter real r = 1.0/0.0; localparam real p = r;
  assign o = p;
endmodule
