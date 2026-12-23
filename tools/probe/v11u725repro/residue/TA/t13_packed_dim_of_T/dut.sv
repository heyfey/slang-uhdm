module c #(parameter type T = logic [3:0], parameter T [1:0] X = 8'h5) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  c u (.o(o));
endmodule
