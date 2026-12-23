module top (output logic [7:0] o);
  localparam logic [7:0] T [3] = '{8'o17, 8'o3, 8'o777};
  assign o = T[0];
endmodule
