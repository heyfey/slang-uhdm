package p;
  localparam int N = $bits(struct packed { logic [3:0] a; logic b; });
endpackage
module top (output logic [7:0] o);
  assign o = p::N;
endmodule
