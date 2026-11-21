module sub #(parameter N = 4, parameter P = 4'h1) (input logic [N-1:0] i, output logic [N-1:0] o);
  for (genvar n = 0; n < N; n++) begin : g
    wire [N-1:0] mask = P >> n;
    assign o[n] = ^(i & mask);
  end
endmodule
module top (input logic [11:0] i, output logic [11:0] o);
  sub #(.N(12), .P(12'h801)) u(i, o);
endmodule
