typedef struct packed { logic [3:0] h; logic [3:0] l; } s_t;
typedef union packed { s_t s; logic [7:0] v; } u_t;
module top(input logic [7:0] a, output logic [7:0] o, output logic [3:0] p);
  u_t x;
  always_comb begin
    x = u_t'(a);
    o = x.v;
    p = x.s.h;
  end
endmodule
