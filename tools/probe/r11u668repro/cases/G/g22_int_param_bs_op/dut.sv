module sub (input logic a, output logic y);
  assign y = a;
endmodule
module top #(parameter int K = 5) (input logic s, output logic y);
  sub u (.a(s & K[2]), .y(y));
endmodule
