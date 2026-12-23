
module top(output real o);
  parameter logic [3:0] p = {10/0};
  assign o = p;
endmodule
