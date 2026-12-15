`define V(n) n``_q
module sub(input logic x, output logic z);
  assign z = x;
endmodule
module top(input logic b, output logic y);
  logic a_q;
  assign a_q = b;
  sub u(.x(`V(a)), .z(y));
endmodule
