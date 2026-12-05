// w01's select in an always block.
package p;
  typedef struct packed { int unsigned w; int unsigned o; } u_t;
  typedef struct packed { u_t u; int unsigned d; } c_t;
endpackage
module dut #(parameter p::c_t C = '{u: '{w: 4, o: 7}, d: 9}) (input logic [7:0] i, output logic [7:0] o);
  typedef struct packed { logic [7:0] id; logic [7:0] ad; } r_t;
  r_t a;
  assign a = '{id: i, ad: i};
  always_comb o = {1'b0, a.id[0 +: C.u.w-1]};
endmodule
