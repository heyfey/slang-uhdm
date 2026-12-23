package pk;
  typedef union packed { logic [7:0] u; logic signed [7:0] s; } u_t;
  typedef struct packed { logic [3:0] h; logic [3:0] l; } s_t;
endpackage
module top(input logic [7:0] a, output logic [7:0] o, output logic [7:0] p, output logic [7:0] q);
  import pk::*;
  assign o = u_t'(a);
  assign p = pk::u_t'(a);
  assign q = pk::s_t'(a);
endmodule
