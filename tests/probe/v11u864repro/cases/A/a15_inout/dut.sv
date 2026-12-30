module M(inout wire a, output logic b);
endmodule
module top;
  wire [1:0] a;
  logic [1:0] b;
  M m [1:0] (.a, .b);
endmodule
