module arb (input logic [3:0][7:0] data_i, output logic [7:0] data_o);
  assign data_o = data_i[0];
endmodule
module top (output logic [7:0] o);
  arb u (.data_i('{default: 8'hA5}), .data_o(o));
endmodule
