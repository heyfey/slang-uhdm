module M(input logic a, output logic b);
endmodule
module top;
  logic a;
  logic [1:0] b;
  M m [1:0] (.a, .b);
endmodule
