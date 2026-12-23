module top(output logic [7:0] o);
  logic [1:0][7:0] ini = '{0: 8'hA5, default: 8'h00};
  assign o = ini[1];
endmodule
