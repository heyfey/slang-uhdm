interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module rt (tys types, input logic a, output logic o, output logic o2);
  for (genvar i = 0; i < 1; ++i) begin : g
    fif x(.t(types));
    fif y(types);
    assign x.v = a;
    assign y.v = a;
    assign o = x.v;
    assign o2 = y.v;
  end
endmodule
module dut (input logic a, output logic o, output logic o2);
  tys ti();
  rt u (ti, a, o, o2);
endmodule
