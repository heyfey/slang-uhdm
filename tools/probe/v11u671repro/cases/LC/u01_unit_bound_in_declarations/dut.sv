parameter int unsigned ZB = 6;
typedef logic [ZB:0] ut_t;
module ch(input logic [ZB-1:0] p, output logic [ZB-1:0] q);
  logic [31:ZB] v;
  wire [ZB:0] n;
  typedef struct packed { logic [ZB:0] m; logic f; } s_t;
  s_t s;
  ut_t t;
  logic [ZB:0] r;
  function automatic logic [ZB:0] f(input logic [ZB:0] x);
    return x;
  endfunction
  assign n = {1'b0, p};
  assign r = f(n);
  assign q = r[ZB-1:0] ^ v[ZB +: 6] ^ s.m[ZB-1:0] ^ t[ZB-1:0];
endmodule
module top(input logic [5:0] p, output logic [5:0] q0, output logic [5:0] q1);
  ch u0(.p(p), .q(q0));
  ch u1(.p(p), .q(q1));
endmodule
