parameter int unsigned Z = 4;
module c;
  logic [15:Z] v;
endmodule
module top; c u1(); c u2(); endmodule
