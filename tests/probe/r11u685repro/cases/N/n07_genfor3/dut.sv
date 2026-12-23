interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module rt (tys types, input logic a, output logic o);
  for (genvar i = 0; i < 3; ++i) begin : g
    fif x(types);
    assign x.v = a;
  end
  assign o = g[2].x.v;
endmodule
module dut (input logic a, output logic o);
  tys ti();
  rt u (ti, a, o);
endmodule
