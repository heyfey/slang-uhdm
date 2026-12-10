module top(input logic clk, input logic [3:0] d, output logic o);
  if (1) begin : g
    typedef struct packed { logic a; } l0_t;
    typedef struct packed { l0_t p; logic b; } l1_t;
    typedef struct packed { l1_t q; logic [1:0] c; } l2_t;
    l2_t v;
    assign v = d;
  end
  assign o = g.v.q.p.a ^ g.v.c[0];
endmodule
