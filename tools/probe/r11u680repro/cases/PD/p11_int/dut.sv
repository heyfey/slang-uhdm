module arb (input int data_i [4], output int data_o);
  assign data_o = data_i[0];
endmodule
module top (output int o);
  arb u (.data_i('{default: 5}), .data_o(o));
endmodule
