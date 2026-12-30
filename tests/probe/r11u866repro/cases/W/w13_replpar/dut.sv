// a replication of a net by a parameter count (UtdSV `{N{a}}`)
module top(input logic a);
  parameter P = 2;
  foo u1(.x({P{a}}));
endmodule
