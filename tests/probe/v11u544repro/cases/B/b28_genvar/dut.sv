module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut (output logic [3:0][7:0] o);
  for (genvar i = 0; i < 4; i++) begin : g
    leaf u (.i(8'(i * 2)), .o(o[i]));
  end
endmodule
