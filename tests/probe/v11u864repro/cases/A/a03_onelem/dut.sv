module M(input logic a, output logic b);
endmodule
module top;
  logic a;
  logic b;
  M m [0:0] (.a, .b);
endmodule
