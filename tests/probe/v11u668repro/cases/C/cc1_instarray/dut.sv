module c #(parameter int N = 4)(input logic [7:0] a, output logic [3:0] y);
  if (1) begin : k
    assign y = (N)'(a);
  end
endmodule
module top(input logic [7:0] a, output logic [7:0] y);
  c u [1:0] (.a(a), .y(y));
endmodule
