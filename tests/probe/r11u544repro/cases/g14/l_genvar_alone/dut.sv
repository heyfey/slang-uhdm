module leaf #(parameter type t = logic) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut (output logic [7:0] o [2]);
  for (genvar k = 0; k < 2; k++) begin : g
    leaf #(.t(logic [7:0])) u (.i(8'(k)), .o(o[k]));
  end
endmodule
