module top(output real o);
  parameter logic [1:0][3:0] p = 10/0;
  assign o = p;
endmodule
