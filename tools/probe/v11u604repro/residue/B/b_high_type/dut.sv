module top (output logic [31:0] o);
  localparam p = $high(logic [5:0]);
  assign o = p;
endmodule
