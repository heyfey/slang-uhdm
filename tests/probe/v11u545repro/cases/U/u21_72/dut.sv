module top (output logic [71:0] o);
  localparam logic [71:0] T [2] = '{72'hFF_DEAD_BEEF_0000_0001, 72'h1};
  assign o = T[0];
endmodule
