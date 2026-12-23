module top (output logic [31:0] o);
  localparam p = $bits(union packed { logic [7:0] a; logic [7:0] b; });
  assign o = p;
endmodule
