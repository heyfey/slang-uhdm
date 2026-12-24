// § forInitPathBaseLhs825: a named-block variable named through the block as the for-init target
module top(output int o);
  initial begin : nb
    int y;
    o = 0; for (nb.y = 0; nb.y < 2; nb.y++) o++;
  end
endmodule
