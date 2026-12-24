module top (output logic [31:0] o);
  localparam p = $size(logic [5:0]);
  assign o = p;
endmodule
