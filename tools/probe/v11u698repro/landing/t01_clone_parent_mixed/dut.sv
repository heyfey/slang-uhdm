module leaf #(parameter type T = logic) (input T i, output logic [5:0] o);
  always_comb o = 6'(i);
endmodule
module hold #(parameter int W = 2) (input logic [5:0] i, output logic [5:0] o0, output logic [5:0] o1, output logic [5:0] o2);
  typedef struct packed { logic [W-1:0] a; logic [1:0] b; } s_t;
  typedef union packed { logic [W+1:0] v; s_t s; } u_t;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  s_t r;
  s_t q = '0;
  u_t n;
  e_t k;
  assign r = s_t'(i[W+1:0]);
  always_comb n = u_t'(i[W+1:0]);
  always_comb k = e_t'(i[1:0]);
  leaf #(.T(s_t)) ua (.i(r), .o(o0));
  leaf #(.T(u_t)) ub (.i(n), .o(o1));
  if (W > 2) begin : g
    leaf #(.T(e_t)) uc (.i(k), .o(o2));
  end else begin : g
    leaf #(.T(s_t)) uc (.i(q), .o(o2));
  end
endmodule
module dut (input logic [5:0] i, output logic [5:0] a0, output logic [5:0] a1, output logic [5:0] a2,
            output logic [5:0] b0, output logic [5:0] b1, output logic [5:0] b2);
  hold #(.W(2)) h0 (.i(i), .o0(a0), .o1(a1), .o2(a2));
  hold #(.W(4)) h1 (.i(i), .o0(b0), .o1(b1), .o2(b2));
endmodule
