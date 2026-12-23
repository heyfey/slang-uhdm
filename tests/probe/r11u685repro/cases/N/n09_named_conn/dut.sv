interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module rt (tys types, input logic a, output logic o);
  fif x(.t(types));
  assign x.v = a;
  assign o = x.v;
endmodule
module dut (input logic a, output logic o);
  tys ti();
  rt u (ti, a, o);
endmodule
