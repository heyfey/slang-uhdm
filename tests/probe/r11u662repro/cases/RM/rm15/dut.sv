interface tys; endinterface
module rt #(parameter int K = 1, parameter int J = 1) (tys types, input logic r, output logic o);
  assign o = r;
endmodule
module dut (input logic r, output logic o);
  tys t();
  rt #(2, 3) u (t, r, o);
endmodule
