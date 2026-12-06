module top (output logic [7:0] o);
  localparam p = $bits(union packed { shortint a; logic [15:0] b; });
  assign o = p;
endmodule
