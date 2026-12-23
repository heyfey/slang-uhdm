package p;
  parameter int A = 5;
endpackage
import p::*;
module leaf(output int o);
  assign o = A;
endmodule
module top;
  for (genvar g = 0; g < 3; g++) begin : gen
    leaf l();
  end
endmodule
