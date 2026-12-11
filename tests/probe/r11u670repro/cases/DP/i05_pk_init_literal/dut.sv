module top(output logic [7:0] o);
  logic [1:0][7:0] ini = 16'hA5A5;
  assign o = ini[1];
endmodule
