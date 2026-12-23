
module top(output real o);
  parameter logic [3:0] q = 3, p = 10/0;
  assign o = p;
endmodule
