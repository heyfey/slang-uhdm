module arb (input logic [7:0] data_i [4], output logic [7:0] data_o);
  assign data_o = data_i[0];
endmodule
module top (output logic [7:0] o [2]);
  for (genvar g = 0; g < 2; g++) begin : G
    arb u (.data_i('{default: 8'hA5}), .data_o(o[g]));
  end
endmodule
