package pk;
  typedef struct packed {logic a; logic b;} p_t;
  typedef enum logic [1:0] {A, B, C} en_t;
endpackage
module dut import pk::*; #(parameter int N = 2, parameter type T = pk::p_t)
  (input logic [7:0] i, output logic [7:0] o0);
  typedef struct packed {logic a; logic b;} e_t;
  typedef struct packed signed {logic a; logic b;} s_t;
  typedef union packed {logic [1:0] x; logic [1:0] y;} u_t;
  typedef struct packed {e_t in; logic [1:0] z;} n_t;
  typedef e_t al_t;
  typedef logic [1:0] vec_t;
  always_comb begin
    vec_t [1:0] v [2];
    v[0] = i[3:0]; v[1] = i[7:4]; o0 = {v[0], v[1]};
  end
endmodule
module top(input logic [7:0] i, output logic [7:0] a0, b0);
  dut u0(i, a0);
  dut #(.N(2), .T(logic [1:0])) u1(i, b0);
endmodule
