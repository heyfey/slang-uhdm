// a replication of a net by a literal count
module top(input logic a);
  foo u1(.x({2{a}}));
endmodule
