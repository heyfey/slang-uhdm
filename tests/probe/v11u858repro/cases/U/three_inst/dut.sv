module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  wire o1, o2, o3;
  foo u1(o1, a), u2(o2, c), u3(o3, v[0]);
endmodule
