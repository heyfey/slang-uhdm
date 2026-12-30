module M(input logic a, output logic b);
endmodule
module top;
  logic [1:0] b;
  M m [1:0] (.a(2'b10), .b);
endmodule
