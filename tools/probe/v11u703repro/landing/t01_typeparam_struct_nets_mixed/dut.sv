package pk;
  typedef struct packed { logic a; logic [2:0] b; } s_t;
  typedef struct packed { s_t in; logic c; } n_t;
  typedef union packed { logic [3:0] w; s_t s; } u_t;
  typedef enum logic [1:0] {E0, E1} e_t;
  typedef struct packed { e_t e; logic [1:0] r; } se_t;
endpackage
package q;
  typedef struct packed { logic a; logic [2:0] b; } s_t;
endpackage
module leaf #(parameter type T = logic, parameter type U = pk::s_t, parameter int N = 2)
             (input logic [3:0] d, output logic [3:0] o, output logic [3:0] o2);
  T v;
  T w [N];
  U uv;
  wire T nw;
  assign nw = T'(d);
  always_comb begin
    v = nw;
    v.a = d[0];
    for (int i = 0; i < N; i++) w[i] = v;
    uv = U'(d);
    uv.b = d[2:0];
  end
  for (genvar g = 0; g < N; g++) begin : gl
    T loc;
    assign loc = w[g];
  end
  assign o = {v.b, v.a} ^ 4'(gl[0].loc);
  assign o2 = 4'(uv) ^ {3'b0, nw.a};
endmodule
module mid #(parameter type MT = pk::s_t) (input logic [3:0] d, output logic [3:0] o, output logic [3:0] o2);
  leaf #(.T(MT), .U(MT), .N(3)) inner (.d(d), .o(o), .o2(o2));
endmodule
module dut (input logic [3:0] d, output logic [3:0] o [5], output logic [3:0] p [5]);
  import pk::*;
  typedef struct packed { logic a; logic [2:0] b; } loc_t;
  leaf #(.T(pk::s_t)) u0 (.d(d), .o(o[0]), .o2(p[0]));
  leaf #(.T(s_t), .U(q::s_t)) u1 (.d(d), .o(o[1]), .o2(p[1]));
  leaf #(.T(loc_t), .U(loc_t)) u2 (.d(d), .o(o[2]), .o2(p[2]));
  leaf #(.T(q::s_t), .U(pk::s_t), .N(1)) u3 (.d(d), .o(o[3]), .o2(p[3]));
  mid m0 (.d(d), .o(o[4]), .o2(p[4]));
endmodule
