interface tys; endinterface
module rt (input logic r, tys types, output logic o);
  assign o = r;
endmodule
module dut (input logic r, output logic o);
  tys t();
  rt u (~r, t, o);
endmodule
