module m (input logic en, input logic [7:0] d, output logic [7:0] q);
  logic [7:0] mx;
  if (1) begin : g
    logic [7:0] a, x;
    assign a = d;
    assign mx = en ? a : '0;
  end
  assign q = mx ^ g.x;
endmodule
module top (input logic en, input logic [7:0] d, output logic [7:0] q0, q1);
  m u0 (.en(en), .d(d), .q(q0));
  m u1 (.en(en), .d(d), .q(q1));
endmodule
