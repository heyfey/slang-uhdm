module top (output logic [31:0] o);
  localparam p = $bits(struct packed { logic [3:0] a; } [2:0][1:0]);
  assign o = p;
endmodule
