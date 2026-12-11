interface tys; endinterface
module rt #(parameter int K = 1, parameter int L = 1, parameter int M = 1) (tys types, input logic r, output logic o);
  assign o = r;
endmodule
module dut (input logic r, output logic o);
  tys t();
  rt #(2, 3, 4) u (t, r, o);
endmodule
