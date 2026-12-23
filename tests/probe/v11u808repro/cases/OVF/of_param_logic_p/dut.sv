module top(output int o);
  localparam logic [1:0] p = 2'b11 + 2'b01;
  assign o = p;
endmodule
