module top(input logic clk, input logic [3:0] d, output logic o);
  if (1) begin : g
    typedef struct packed { logic [1:0] a; logic [1:0] b; } in_t;
    typedef union packed { in_t s; logic [3:0] raw; } u_t;
    u_t v;
    assign v.raw = d;
  end
  assign o = g.v.s.a[0] ^ g.v.s.b[1];
endmodule
