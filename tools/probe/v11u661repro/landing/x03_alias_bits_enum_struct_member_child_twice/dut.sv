package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module ch(input logic [6:0] d, output logic q);
  import pk::*;
  if (1) begin : g
    typedef struct packed { logic [1:0] a; } in_t;
    typedef struct packed { in_t x; logic z; } out_t;
    out_t s;
    enum logic {LO, HI} lv;
    logic [$bits(pk::alias_t)-1:0] v;
    assign v = d;
    assign s = v[2:0];
    assign lv = s.z ? HI : LO;
  end
  assign q = (g.lv == g.HI) ^ g.s.x.a[0];
endmodule
module top(input logic [6:0] d, output logic [2:0] o);
  for (genvar i = 0; i < 2; i++) begin : l
    ch c (.d(d), .q(o[i]));
  end
  ch c2 (.d(~d), .q(o[2]));
endmodule
