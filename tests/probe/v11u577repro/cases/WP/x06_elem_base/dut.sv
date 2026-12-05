package p;
  typedef struct packed { int unsigned w; int unsigned o; } u_t;
  typedef struct packed { u_t u; int unsigned d; } c_t;
endpackage
module dut #(parameter p::c_t C = '{u: '{w: 4, o: 2}, d: 9}) (input logic [7:0] i, input logic k, output logic [3:0] o);
  typedef struct packed { logic [7:0] id; logic [7:0] ad; } r_t;
  r_t r [2];
  assign r[0] = '{id: i, ad: i};
  assign r[1] = '{id: ~i, ad: i};
  always_comb o = r[k].id[0 +: C.u.w];
endmodule
