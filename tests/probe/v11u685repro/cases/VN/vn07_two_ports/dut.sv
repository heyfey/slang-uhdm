interface tys; endinterface
interface fif (tys t, tys s);
  logic v;
endinterface
module dut (input logic a, output logic o, output logic o2);
  tys t();
  tys s();
  for (genvar i = 0; i < 1; ++i) begin : g
    fif x(t, s);
    fif y(.t(t), .s(s));
    assign x.v = a;
    assign y.v = a;
  end
  assign o = g[0].x.v;
  assign o2 = g[0].y.v;
endmodule
