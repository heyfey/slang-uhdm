module top (output logic [7:0] o);
  localparam p = $bits(logic [47:0]);
  assign o = p;
endmodule
