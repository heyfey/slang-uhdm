module top (output logic [7:0] o);
  localparam logic [7:0] T [2] = '{8'hA5, 8'h3C};
  always_comb o = T[1];
endmodule
