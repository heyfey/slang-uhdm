interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module rt (tys t, input logic a, output logic o);
  for (genvar i = 0; i < 1; ++i) begin : g
    fif x(t);
    assign x.v = a;
  end
  assign o = g[0].x.v;
endmodule
module dut (input logic a, output logic o);
  tys ti();
  rt u (ti, a, o);
endmodule
