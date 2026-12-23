package p;
  typedef struct packed { int unsigned w; int unsigned o; } u_t;
  typedef struct packed { u_t u; int unsigned d; } c_t;
endpackage
module dut #(parameter p::u_t U = '{w: 4, o: 2}) (input logic [7:0] i, output logic [3:0] o);
  typedef struct packed { logic [7:0] id; logic [7:0] ad; } r_t;
  r_t r;
  assign r = '{id: i, ad: i};
  always_comb o = r.id[0 +: U.w];
endmodule
