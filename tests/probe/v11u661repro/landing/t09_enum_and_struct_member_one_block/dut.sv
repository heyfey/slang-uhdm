module top(input logic clk, input logic [3:0] d, output logic o);
  if (1) begin : g
    typedef struct packed { logic [1:0] a; } in_t;
    typedef struct packed { in_t x; logic z; } out_t;
    out_t v;
    enum logic [1:0] {A, B} st;
    assign v = d[2:0];
    assign st = d[3] ? B : A;
  end
  assign o = g.v.x.a[0] ^ (g.st == g.B);
endmodule
