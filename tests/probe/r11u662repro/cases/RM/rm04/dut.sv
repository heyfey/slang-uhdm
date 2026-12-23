interface tys; endinterface
interface fif #(parameter int K = 1) (tys types);
  logic valid;
endinterface
module rt #(parameter int K = 1) (tys types, fif in_if, output logic o);
  assign o = in_if.valid;
endmodule
module dut (input logic v, output logic o);
  tys t();
  fif #(.K(2)) f(t);
  assign f.valid = v;
  rt #(.K(2)) u (t, f, o);
endmodule
