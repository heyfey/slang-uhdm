module M(input logic a, output logic b);
endmodule
module top;
  logic [1:0] a;
  logic [1:0] b;
  for (genvar i = 0; i < 3; i++) begin : G
    M m [1:0] (.*);
  end
endmodule
