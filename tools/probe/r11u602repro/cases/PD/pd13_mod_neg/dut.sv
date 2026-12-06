module top(output int o);
  reg [3:0] la [1:-1];
  assign o = la[0];
endmodule
