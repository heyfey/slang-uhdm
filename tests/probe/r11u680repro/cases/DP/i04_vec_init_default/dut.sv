module top(output logic [7:0] o);
  logic [7:0] ini = '{default: 1'b1};
  assign o = ini;
endmodule
