module top (output logic signed [7:0] o);
  localparam logic signed [7:0] T [2] = '{8'sh0, 8'sb1010_0101};
  assign o = T[1];
endmodule
