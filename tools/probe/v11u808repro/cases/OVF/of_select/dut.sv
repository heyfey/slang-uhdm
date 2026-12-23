module top(output int o);
  localparam [3:0] a = 4'b1111;
  localparam p = a[1:0] + 2'b01;
  assign o = p;
endmodule
