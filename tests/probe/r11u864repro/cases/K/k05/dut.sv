module M(input logic a, output logic b);
endmodule
module top;
  logic a;
  logic b;
  M m (.a, .b);
endmodule
