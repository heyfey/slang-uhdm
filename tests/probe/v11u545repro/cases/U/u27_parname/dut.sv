module top (output logic [7:0] o);
  localparam int I = 1;
  localparam logic [7:0] T [2] = '{8'h1, 8'h2};
  assign o = T[I];
endmodule
