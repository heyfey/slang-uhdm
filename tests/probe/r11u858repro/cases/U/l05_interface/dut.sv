interface ifc(input logic a);
  logic b;
  foo u1(.x(a), .y(b));
endinterface
module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  ifc i(a);
endmodule
