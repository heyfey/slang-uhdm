interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module dut (input logic a, output logic o);
  tys ti();
  for (genvar i = 0; i < 1; ++i) begin : g
    fif x(ti);
    assign x.v = a;
  end
  assign o = g[0].x.v;
endmodule
