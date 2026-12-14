module c #(parameter type T = int, parameter T X = 3) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  c #(.T(logic [7:0])) u (.o);
endmodule
