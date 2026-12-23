module top(output int o);
  localparam logic [64:0] A = 65'd5, B = 65'd3;
  localparam logic [64:0] P = A === B;
  assign o = P;
endmodule
