module M(input logic a, output logic b);
endmodule
module top;
  logic [1:0] a;
  logic [1:0] b;
  for (genvar g = 0; g < 3; g++) begin : G
    M m [1:0] (.a, .b);
  end
endmodule
