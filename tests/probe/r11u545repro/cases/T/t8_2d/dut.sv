module top (output logic [7:0] o);
  localparam logic [7:0] T [2][2] = '{'{8'h01, 8'h02}, '{8'h03, 8'h04}};
  assign o = T[1][0];
endmodule
