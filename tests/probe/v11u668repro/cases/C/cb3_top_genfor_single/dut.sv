module top #(parameter int N = 4)(input logic [7:0] a, output logic [3:0] y);
  for (genvar i = 0; i < 1; i++) begin : g
    assign y = (N)'(a);
  end
endmodule
