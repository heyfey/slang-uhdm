module top (output logic [3:0] o);
  localparam logic [3:0] T [2] = '{4'b1010, 4'b0110};
  assign o = T[1];
endmodule
