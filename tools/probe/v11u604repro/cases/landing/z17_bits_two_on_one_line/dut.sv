module top (output logic [7:0] o);
  localparam int A = $bits(struct packed { int x; }) + $bits(union packed { shortint y; logic [15:0] z; });
  assign o = A;
endmodule
