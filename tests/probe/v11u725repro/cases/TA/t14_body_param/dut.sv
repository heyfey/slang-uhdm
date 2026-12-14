module c #(parameter type T = logic [7:0]) (output logic o);
  parameter T X = 8'h5;
  assign o = ^X;
endmodule
module dut (output logic o);
  c u (.o(o));
endmodule
