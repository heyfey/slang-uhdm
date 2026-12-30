module M(input logic a [1:0], output logic b);
endmodule
module top;
  logic a [1:0][1:0];
  logic [1:0] b;
  M m [1:0] (.a, .b);
endmodule
