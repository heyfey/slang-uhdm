// landing 883 z03: nets and variables of struct, enum and union types, and port kinds
typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pair_t;
typedef enum logic [1:0] {E0, E1, E2} e_t;
typedef union packed { logic [7:0] b; pair_t p; } u_t;
module sub (input wire pair_t pi, input var pair_t pv, input e_t ei, output pair_t po, inout wire [1:0] io, input logic [3:0] rf);
  assign po = pi;
endmodule
module dut (input pair_t a, output pair_t y, inout wire [1:0] z);
  wire pair_t wn;
  pair_t vn;
  wire e_t en;
  e_t ev;
  wire u_t un;
  tri pair_t tn;
  logic [3:0] r;
  assign wn = a, en = E1, un = 8'h5a, tn = a;
  always_comb begin vn = wn; ev = en; end
  sub s0 (.pi(wn), .pv(vn), .ei(ev), .po(y), .io(z), .rf(r));
endmodule
