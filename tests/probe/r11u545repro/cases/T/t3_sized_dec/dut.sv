module top (output logic [7:0] o);
  localparam logic [7:0] T [2] = '{8'd5, 8'd9};
  assign o = T[0];
endmodule
