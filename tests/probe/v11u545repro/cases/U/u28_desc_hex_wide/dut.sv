module top (output logic [31:0] o);
  localparam bit [31:0] T [0:1] = '{32'hcafe_f00d, 32'h0000_00_01};
  assign o = T[1];
endmodule
