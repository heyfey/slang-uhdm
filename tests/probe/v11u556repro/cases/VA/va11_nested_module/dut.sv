int label = 7;
module top(output int o);
  module inner(output int q);
    assign q = label;
  endmodule
  inner u(.q(o));
endmodule
