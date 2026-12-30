module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  foo #(.W(2)) u1(b, a);
endmodule
