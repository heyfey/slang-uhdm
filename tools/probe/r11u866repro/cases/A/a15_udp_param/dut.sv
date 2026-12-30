// residue: a udp-shaped statement with a parameter as a whole actual is
// written (elaborated view equal), but golden's definition-view reference
// binds the parameter's constant (vpiActual), which ours leaves unbound
module top(input logic a, output logic b);
  parameter P = 2;
  foo u1(P, b);
endmodule
