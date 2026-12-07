module top(output int o);
  localparam logic [3:0] A = 4'b1101;
  localparam int P = A ==? 4'b1x0z;
  assign o = P;
endmodule
