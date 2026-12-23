interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module rt (tys types, input logic a, output logic o);
  if (1) begin : g
    fif x(types);
    assign x.v = a;
  end
  assign o = g.x.v;
endmodule
module dut (input logic a, output logic o);
  tys ti();
  rt u (ti, a, o);
endmodule
