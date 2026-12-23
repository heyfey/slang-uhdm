module top(output logic [7:0] o);
  logic [7:0] ini [2] = '{default: 8'hA5};
  assign o = ini[1];
endmodule
