module top (output logic [15:0] o);
  localparam logic [7:0] T [2] = '{8'h0, 8'd200};
  assign o = T[1];
endmodule
