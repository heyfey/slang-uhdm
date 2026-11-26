module top (output logic signed [7:0] o);
  localparam logic signed [7:0] T [2] = '{8'sh7f, 8'sd12};
  assign o = T[1];
endmodule
