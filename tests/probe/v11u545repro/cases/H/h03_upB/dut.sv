module top (output logic [3:0] o);
  localparam logic [3:0] T [2] = '{4'h0, 4'B1010};
  assign o = T[1];
endmodule
