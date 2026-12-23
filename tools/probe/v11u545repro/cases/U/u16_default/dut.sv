module top (output logic [7:0] o);
  localparam logic [7:0] T [3] = '{default: 8'hAA};
  assign o = T[1];
endmodule
