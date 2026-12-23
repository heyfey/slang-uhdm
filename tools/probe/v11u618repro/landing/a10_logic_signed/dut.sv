
module top(output real o);
  parameter logic signed [7:0] p = -8'sd5/8'sd0;
  assign o = p;
endmodule
