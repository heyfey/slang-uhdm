module c #(parameter int N = 4)(input logic [7:0] a, output logic [7:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    if (i == 0) begin : k
      assign y[N-1:0] = (N)'(a);
    end
  end
endmodule
module top(input logic [7:0] a, output logic [7:0] y0);
  c u0(.a(a), .y(y0));
endmodule
