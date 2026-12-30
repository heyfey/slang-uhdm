program prg(input logic a);
  foo u1(.x(a));
endprogram
module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  prg p(a);
endmodule
