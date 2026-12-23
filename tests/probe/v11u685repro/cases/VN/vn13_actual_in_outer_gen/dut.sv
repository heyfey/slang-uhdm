interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module dut (input logic a, output logic o);
  tys t();
  for (genvar i = 0; i < 1; ++i) begin : g
    tys t();
    if (1) begin : k
      fif x(t);
      assign x.v = a;
    end
  end
  assign o = g[0].k.x.v;
endmodule
