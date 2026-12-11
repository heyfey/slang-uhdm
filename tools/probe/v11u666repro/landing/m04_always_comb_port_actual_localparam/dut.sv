module ch(input logic [7:0] d, output logic [7:0] q);
  assign q = d;
endmodule
module top(input logic [3:0] x, input logic [3:0] y, output logic [7:0] o, output logic [7:0] o2);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  function automatic s_t f(input logic [3:0] p, input logic [3:0] q);
    s_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
  logic [7:0] w;
  always_comb w = f(x, y);
  ch c (.d(f(y, x)), .q(o));
  localparam s_t LP = f(4'd1, 4'd2);
  assign o2 = w ^ LP;
endmodule
