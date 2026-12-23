int label = 7;
module top(output int o);
  int r;
  initial begin : label
    r = 1;
  end
  assign o = r;
endmodule
