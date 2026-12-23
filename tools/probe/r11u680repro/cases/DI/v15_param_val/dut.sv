module top #(parameter logic [7:0] P = 8'hA5) (output logic [7:0] o);
  logic [1:0][7:0] ini = '{default: P};
  assign o = ini[1];
endmodule
