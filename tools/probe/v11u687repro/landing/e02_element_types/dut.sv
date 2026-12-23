package pk;
  typedef struct packed {logic a; logic b;} p_t;
  typedef enum logic [1:0] {A, B, C} en_t;
endpackage
module dut import pk::*; #(parameter int N = 2, parameter type T = pk::p_t)
  (input logic [7:0] i, output logic [7:0] o0, o1, o2, o3);
  typedef struct packed {logic a; logic b;} e_t;
  typedef struct packed signed {logic a; logic b;} s_t;
  typedef union packed {logic [1:0] x; logic [1:0] y;} u_t;
  typedef struct packed {e_t in; logic [1:0] z;} n_t;
  typedef e_t al_t;
  typedef logic [1:0] vec_t;
  always_comb begin
    p_t [1:0] v0;
    pk::p_t [1:0] v1;
    en_t [1:0] v2;
    u_t [1:0] v3;
    s_t [1:0] v4;
    v0 = i[3:0]; v1 = i[7:4]; v2 = i[3:0]; v3 = i[7:4]; v4 = i[3:0];
    o0 = {v0, v1} ^ {v2, v3} ^ {4'b0, v4};
  end
  always_comb begin
    n_t [1:0] v5;
    al_t [1:0] v6;
    T [1:0] v7;
    vec_t [1:0] v8;
    v5 = i; v6 = i[3:0]; v7 = i[7:4]; v8 = i[3:0];
    o1 = v5 ^ {v6, v7} ^ {4'b0, v8};
  end
  always_comb begin
    e_t [1:0][1:0] v9;
    e_t [0:1] v10;
    e_t [N-1:0] v11;
    e_t [1:0] v12 [2];
    v9 = i; v10 = i[3:0]; v11 = i[3:0]; v12[0] = i[3:0]; v12[1] = i[7:4];
    o2 = v9 ^ {v10, v11} ^ {v12[0], v12[1]};
  end
  always_comb begin
    automatic e_t [1:0] v13 = i[3:0];
    e_t v14;
    e_t [1:0] v15, v16;
    v14 = i[1:0]; v15 = i[7:4]; v16 = v15;
    o3 = {v13, v16} ^ {6'b0, v14};
  end
endmodule
module top(input logic [7:0] i, output logic [7:0] a0, a1, a2, a3, b0, b1, b2, b3);
  dut u0(i, a0, a1, a2, a3);
  dut #(.N(2), .T(logic [1:0])) u1(i, b0, b1, b2, b3);
endmodule
