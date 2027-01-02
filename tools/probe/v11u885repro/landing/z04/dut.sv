// landing 885 z04: typedefs of the compilation unit: a vector, a signed vector, an alias, an enum, a struct, an unused one
typedef logic [7:0] byte_t;
typedef logic signed [15:0] sword_t;
typedef byte_t alias_t;
typedef enum logic [1:0] {IDLE, RUN, DONE} state_t;
typedef struct packed { byte_t hi; byte_t lo; } pair_t;
typedef logic [2:0] unused_t;
module child (input byte_t a, output alias_t y);
  assign y = ~a;
endmodule
module dut (input byte_t a, input sword_t s, input pair_t p, output alias_t y, output state_t st, output logic [15:0] o);
  byte_t t;
  state_t nx;
  child c (.a(a), .y(t));
  always_comb begin
    nx = (a == 8'd0) ? IDLE : (s < 0) ? RUN : DONE;
  end
  assign st = nx;
  assign y = t ^ p.lo;
  assign o = {p.hi, t};
endmodule
