// a named override whose value is a bare parameter: the parameter's
// elaborated value (Unisim `.BANDWIDTH(BANDWIDTH)`)
module top(input logic a);
  parameter P = 2;
  foo #(.W(P)) u1(.x(a));
endmodule
