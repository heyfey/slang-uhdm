typedef logic [5:0] q_t;
`include "child.svh"
module top (input logic [5:0] i, output logic [5:0] o);
  child c (.i(i), .o(o));
endmodule
