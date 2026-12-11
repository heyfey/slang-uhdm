module top(output logic [7:0] o);
  logic [1:0][7:0] ini = '{8'hA5, 8'h5A};
  assign o = ini[1];
endmodule
