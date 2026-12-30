// a udp-shaped statement (ordered, no override): the actual is compiled
// without the reduce
module top(input logic a, output logic b);
  parameter P = 2;
  foo u1(P + 1, b);
endmodule
