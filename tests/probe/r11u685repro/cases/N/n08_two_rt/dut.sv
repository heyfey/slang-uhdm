interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module rt (tys types, input logic a, output logic o);
  fif x(types);
  assign x.v = a;
  assign o = x.v;
endmodule
module dut (input logic a, output logic o, output logic o2);
  tys ti();
  rt u (ti, a, o);
  rt w (ti, a, o2);
endmodule
