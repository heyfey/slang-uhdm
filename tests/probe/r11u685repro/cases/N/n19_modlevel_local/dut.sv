interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module rt (input logic a, output logic o);
  tys types();
  fif x(types);
  assign x.v = a;
  assign o = x.v;
endmodule
module dut (input logic a, output logic o);
  rt u (a, o);
endmodule
