module m #(parameter int SP = 0) (output int o);
  assign o = SP;
endmodule
module dut (output int o);
  localparam int PAT [2] = '{default:1};
  localparam int USE = PAT[0] + 2;
  m #(.SP(USE)) u (.o(o));
endmodule
