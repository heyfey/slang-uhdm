
module top(output real o);
  parameter logic [3:0] p = 1 ? 10/0 : 2;
  assign o = p;
endmodule
