module c #(parameter type T = logic [7:0], parameter T X = 8'h3) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  c #(.T(logic [3:0])) u (.o);
endmodule
