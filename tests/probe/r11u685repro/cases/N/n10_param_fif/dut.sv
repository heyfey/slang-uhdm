interface tys; endinterface
interface fif #(parameter int K = 1) (tys t);
  logic v;
endinterface
module rt (tys types, input logic a, output logic o);
  for (genvar i = 0; i < 1; ++i) begin : g
    fif #(.K(2)) x(types);
    assign x.v = a;
  end
  assign o = g[0].x.v;
endmodule
module dut (input logic a, output logic o);
  tys ti();
  rt u (ti, a, o);
endmodule
