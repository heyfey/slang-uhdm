module top (output logic [63:0] o);
  localparam logic [63:0] T [2] = '{64'hDEAD_BEEF_0000_0001, 64'h0};
  assign o = T[0];
endmodule
