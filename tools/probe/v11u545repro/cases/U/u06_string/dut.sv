module top (output logic [15:0] o);
  localparam logic [15:0] T [2] = '{"AB", "cd"};
  assign o = T[1];
endmodule
