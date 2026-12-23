module top(input logic clk, input logic [3:0] d, output logic o);
  parameter bit WIDE = 0;
  if (WIDE) begin : g
    typedef struct packed { logic [2:0] a; } in_t;
    typedef struct packed { in_t x; logic z; } out_t;
    out_t v;
    assign v = d;
  end else begin : g
    typedef struct packed { logic a; } in_t;
    typedef struct packed { in_t x; in_t [1:0] y; logic z; } out_t;
    out_t v;
    assign v = d;
  end
  assign o = g.v.x.a ^ g.v.z;
endmodule
