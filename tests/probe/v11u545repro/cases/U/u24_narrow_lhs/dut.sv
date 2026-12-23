module top (output logic [3:0] o);
  localparam logic [7:0] T [2] = '{8'hA5, 8'h5A};
  assign o = T[0];
endmodule
