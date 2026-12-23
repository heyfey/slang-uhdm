interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module dut (input logic a, output logic o);
  tys t();
  fif x(t);
  assign x.v = a;
  assign o = x.v;
endmodule
