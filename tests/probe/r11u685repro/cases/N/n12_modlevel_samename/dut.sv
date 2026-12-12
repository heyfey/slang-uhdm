interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module rt (tys t, input logic a, output logic o);
  fif x(t);
  assign x.v = a;
  assign o = x.v;
endmodule
module dut (input logic a, output logic o);
  tys ti();
  rt u (ti, a, o);
endmodule
