module top #(parameter int N = 4)(input logic [7:0] a, output logic [3:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    if (i == 0) begin : k
      assign y = (N)'(a);
    end
  end
endmodule
