// § std2023Default833: `class automatic` (1800-2017; 1800-2023 rejects it): Surelog v2.3 reads it, the reading stays 1800-2017
module top(output int o);
  class automatic C;
    int x = 4;
  endclass
  initial begin C c = new; o = c.x; end
endmodule
