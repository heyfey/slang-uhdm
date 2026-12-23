module c #(parameter type T = logic [7:0], parameter T X = '0) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  c #(.T(logic [3:0]), .X(4'h3)) u (.o(o));
endmodule
