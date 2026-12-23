module c #(parameter int N = 4)(input logic [7:0] a, output logic [7:0] y);
  if (1) begin : k
    assign y[N-1:0] = (N)'(a);
  end
endmodule
module top(input logic [7:0] a, output logic [7:0] y0, output logic [7:0] y1);
  c #(.N(2)) u0(.a(a), .y(y0));
  c #(.N(3)) u1(.a(a), .y(y1));
endmodule
