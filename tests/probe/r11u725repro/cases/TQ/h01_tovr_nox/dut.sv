module c #(parameter type T = logic) (output logic o);
  assign o = 1'b0;
endmodule
module dut (output logic o);
  c #(.T(logic [7:0])) u (.o);
endmodule
