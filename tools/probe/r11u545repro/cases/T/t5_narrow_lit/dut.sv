module top (output logic [31:0] o);
  localparam logic [31:0] T [2] = '{8'hff, 8'h0f};
  assign o = T[0];
endmodule
