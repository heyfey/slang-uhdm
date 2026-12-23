module c #(parameter type T = logic [3:0], parameter T X = 4'h3) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  c #(.T(logic [7:0]), .X(8'hA5)) u (.o);
endmodule
