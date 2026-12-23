module leaf #(parameter type t = logic) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut (input logic [63:0] x, output logic [7:0] o [2]);
  for (genvar k = 0; k < 2; k++) begin : g
    leaf #(.t(logic [63:0])) u (.i(x ^ 64'(k + 1)), .o(o[k]));
  end
endmodule
