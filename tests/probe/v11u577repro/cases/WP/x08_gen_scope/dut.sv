package p;
  typedef struct packed { int unsigned w; int unsigned o; } u_t;
  typedef struct packed { u_t u; int unsigned d; } c_t;
endpackage
module dut #(parameter p::c_t C = '{u: '{w: 4, o: 2}, d: 9}) (input logic [7:0] i, output logic [3:0] o [2]);
  typedef struct packed { logic [7:0] id; logic [7:0] ad; } r_t;
  for (genvar g = 0; g < 2; g++) begin : gg
    r_t r;
    assign r = '{id: i, ad: i};
    always_comb o[g] = r.id[g +: C.u.w];
  end
endmodule
