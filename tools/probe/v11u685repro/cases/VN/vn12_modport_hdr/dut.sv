interface tys; logic q; modport mp(input q); endinterface
interface fif (tys.mp t);
  logic v;
endinterface
module dut (input logic a, output logic o, output logic o2);
  tys t();
  for (genvar i = 0; i < 1; ++i) begin : g
    fif x(t);
    fif y(t);
    assign x.v = a;
    assign y.v = a;
  end
  assign o = g[0].x.v;
  assign o2 = g[0].y.v;
endmodule
