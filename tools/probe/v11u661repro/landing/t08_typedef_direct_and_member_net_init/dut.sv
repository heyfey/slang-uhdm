module top(input logic clk, input logic [3:0] d, output logic o);
  if (1) begin : g
    typedef struct packed { logic [1:0] a; } in_t;
    typedef struct packed { in_t x; logic [1:0] z; } out_t;
    in_t direct;
    out_t v;
    wire [3:0] n = ~d;
    assign direct = d[1:0];
    assign v = n;
  end
  assign o = g.direct.a[0] ^ g.v.x.a[1] ^ g.v.z[0];
endmodule
