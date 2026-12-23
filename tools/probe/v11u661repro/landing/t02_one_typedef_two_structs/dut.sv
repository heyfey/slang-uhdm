module top(input logic clk, input logic [3:0] d, output logic o);
  if (1) begin : g
    typedef struct packed { logic [1:0] a; logic b; } in_t;
    typedef struct packed { in_t x; logic z; } s1_t;
    typedef struct packed { logic w; in_t y; } s2_t;
    s1_t v1;
    s2_t v2;
    assign v1 = d;
    assign v2 = ~d;
  end
  assign o = g.v1.x.b ^ g.v2.y.a[1];
endmodule
