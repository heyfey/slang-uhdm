module c #(parameter type T = logic [7:0], parameter T X = {4'h1, 4'h2}) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  c #(.T(logic [3:0])) u (.o(o));
endmodule
