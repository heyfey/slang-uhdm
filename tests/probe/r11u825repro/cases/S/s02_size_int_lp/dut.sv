module top (output logic [31:0] o);
  localparam p = $size(int);
  assign o = p;
endmodule
