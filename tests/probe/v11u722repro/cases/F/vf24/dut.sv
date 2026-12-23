module m (input logic en, input logic [7:0] d, output logic [7:0] q);
  if (1) begin : g
    logic [7:0] a;
    assign a = d;
    if (1) begin : h
      logic [7:0] b, x2;
      assign b = d;
      assign x2 = en ? b : '0;
    end
  end
  assign q = g.h.x2;
endmodule
module top (input logic en, input logic [7:0] d, output logic [7:0] q0, q1);
  m u0 (.en(en), .d(d), .q(q0));
  m u1 (.en(en), .d(d), .q(q1));
endmodule
