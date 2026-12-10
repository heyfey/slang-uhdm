module ch(input logic [2:0] p, output logic q);
  assign q = ^p;
endmodule
module top(input logic [3:0] d, output logic o);
  if (1) begin : g
    typedef struct packed { logic [1:0] a; } in_t;
    typedef struct packed { in_t x; logic z; } out_t;
    out_t v;
    wire out_t n;
    logic q;
    assign v = d[2:0];
    assign n = ~d[2:0];
    ch c (.p(v), .q(q));
  end
  assign o = g.q ^ g.n.x.a[0];
endmodule
