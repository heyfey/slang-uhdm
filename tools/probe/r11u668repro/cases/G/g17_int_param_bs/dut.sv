module sub (input logic a, output logic y);
  assign y = a;
endmodule
module top #(parameter int K = 5) (output logic y);
  sub u (.a(K[2]), .y(y));
endmodule
