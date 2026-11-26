module top (output logic [3:0] o);
  localparam logic [3:0] T [2] = '{8'h13, 8'h04};
  assign o = T[0];
endmodule
