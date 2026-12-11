module top #(parameter int N = 4)(input logic [7:0] a, output logic [3:0] y);
  if (1) begin : g
    if (1) begin : k
      assign y = (N)'(a);
    end
  end
endmodule
