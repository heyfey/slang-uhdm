module c #(parameter type T = byte, parameter T X = 5) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  c u (.o(o));
endmodule
