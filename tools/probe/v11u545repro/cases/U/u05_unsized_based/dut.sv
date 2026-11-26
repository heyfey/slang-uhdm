module top (output logic [31:0] o, output logic [31:0] p);
  localparam logic [31:0] T [2] = '{'hFF, 'b101};
  assign o = T[0];
  assign p = T[1];
endmodule
