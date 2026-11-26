module top (output logic [3:0] o, output logic [7:0] p);
  localparam logic [3:0] T [2] = '{4'bx01z, 4'b0000};
  localparam logic [7:0] H [2] = '{8'hzz, 8'hx5};
  assign o = T[0];
  assign p = H[1];
endmodule
