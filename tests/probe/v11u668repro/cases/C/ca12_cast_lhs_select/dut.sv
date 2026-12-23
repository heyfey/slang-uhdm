module top #(parameter int N = 4)(input logic [7:0] a, input logic [7:0] b, output logic [3:0] y);
  if (1) begin : g
    assign y[1:0] = (N)'(a);
  end
endmodule
