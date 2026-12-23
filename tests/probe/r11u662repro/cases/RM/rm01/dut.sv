interface tys; endinterface
module rt (tys types, input logic r, output logic o);
  assign o = r;
endmodule
module dut (input logic r, output logic o);
  tys t();
  rt u (t, r, o);
endmodule
