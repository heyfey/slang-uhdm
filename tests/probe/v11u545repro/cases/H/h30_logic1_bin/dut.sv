module top (output logic o);
  localparam logic [3:0] T [2] = '{4'h0, 4'b0101};
  assign o = T[1];
endmodule
