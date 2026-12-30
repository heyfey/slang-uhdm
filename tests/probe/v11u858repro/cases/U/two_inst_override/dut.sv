module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  wire o1, o2;
  foo #(.W(1)) u1(o1, a), u2(o2, c);
endmodule
