interface tys; endinterface
module rt #(parameter int K = 1) (tys types, input logic r, output logic o);
  assign o = r;
endmodule
module dut (input logic r, output logic o1, o2);
  tys t();
  rt #(.K(2)) u1 (t, r, o1);
  rt #(.K(3)) u2 (t, r, o2);
endmodule
