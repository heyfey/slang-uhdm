module top (output logic [7:0] o);
  localparam logic [7:0] T [1:0] = '{8'hA5, 8'h3C};
  assign o = T[1];
endmodule
