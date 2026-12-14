module c #(parameter type T = logic [7:0], parameter T X = 8'h5, parameter T Y = 8'h7) (output logic o);
  assign o = ^Y;
endmodule
module dut (output logic o);
  c u (.o(o));
endmodule
