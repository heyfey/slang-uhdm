module arb (input logic [7:0] data_i [4], output logic [7:0] data_o);
  assign data_o = data_i[0];
endmodule
module top (output logic [7:0] o);
  arb u (.data_i('{default: '0}), .data_o(o));
endmodule
