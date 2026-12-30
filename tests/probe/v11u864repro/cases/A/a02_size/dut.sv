module M(input logic a, output logic b);
endmodule
module top;
  logic [1:0] a;
  logic [1:0] b;
  M m [2] (.a, .b);
endmodule
