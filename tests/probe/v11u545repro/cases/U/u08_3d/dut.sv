module top (output logic [7:0] o);
  localparam logic [7:0] T [2][2][2] = '{'{'{8'h1, 8'h2}, '{8'h3, 8'h4}}, '{'{8'h5, 8'h6}, '{8'h7, 8'h8}}};
  assign o = T[1][0][1];
endmodule
