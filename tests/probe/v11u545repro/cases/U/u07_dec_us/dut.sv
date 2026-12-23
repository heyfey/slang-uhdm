module top (output logic [15:0] o);
  localparam logic [15:0] T [2] = '{16'd1_000, 16'D7};
  assign o = T[0];
endmodule
