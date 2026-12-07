module top(output int o);
  localparam logic [3:0] A = 4'd5, B = 4'd3;
  localparam logic [3:0] P = A === B;
  assign o = P;
endmodule
