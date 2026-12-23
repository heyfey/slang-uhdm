module top (output int o);
  localparam int D = 3;
  int m [2];
  always_comb begin
    m = '{0: D, 1: D};
  end
  assign o = m[1];
endmodule
