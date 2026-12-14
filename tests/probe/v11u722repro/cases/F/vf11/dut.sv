module m #(parameter int N = 2) (input logic en, input logic [7:0] d, output logic [7:0] q);
  logic [7:0] mv;
  assign mv = d;
  for (genvar k = 0; k < N; k++) begin : g
    logic [7:0] a, x;
    wire [7:0] w; assign w = d;
    assign a = d ^ 8'(k);
    assign x = en ? w : '0;
  end
  assign q = g[0].x;
endmodule
module top (input logic en, input logic [7:0] d, output logic [7:0] q0, q1);
  m u0 (.en(en), .d(d), .q(q0));
  m #(.N(1)) u1 (.en(en), .d(d), .q(q1));
endmodule
