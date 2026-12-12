interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module dut (input logic a, output logic o, output logic o2);
  tys t[2]();
  for (genvar i = 0; i < 1; ++i) begin : g
    fif x(t[0]);
    fif y(t[1]);
    assign x.v = a;
    assign y.v = a;
  end
  assign o = g[0].x.v;
  assign o2 = g[0].y.v;
endmodule
