module top (output logic [7:0] o);
  localparam logic [7:0] T [2] = '{8'dx, 8'd3};
  assign o = T[0];
endmodule
