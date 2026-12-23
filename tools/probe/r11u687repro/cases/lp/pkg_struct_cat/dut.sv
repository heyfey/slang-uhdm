package p;
  typedef struct packed {logic a; logic b;} e_t;
  typedef e_t [0:1] arr_t;
endpackage
module top(input logic [1:0] s, output logic [1:0] o);
  localparam p::arr_t V = {2'd1, 2'd2};
  assign o = V[s[0]];
endmodule
