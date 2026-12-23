module c #(parameter type T = logic [3:0], parameter T X = 4'h5) (output logic o);
  assign o = ^X ^ 1'b0;
endmodule
module dut (output logic o);
  c u (.o);
endmodule
