module top #(parameter int unsigned N = 4)(input logic [7:0] a, output logic [3:0] y);
  if (1) begin : g
    assign y = (N)'(a);
  end
endmodule
