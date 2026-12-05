// The width is the parameter path alone (no operation).
package p;
  typedef struct packed { int unsigned w; int unsigned o; } u_t;
  typedef struct packed { u_t u; int unsigned d; } c_t;
endpackage
module dut #(parameter p::c_t C = '{u: '{w: 4, o: 7}, d: 9}) (input logic [7:0] i, output logic [7:0] o);
  typedef struct packed { logic [7:0] id; logic [7:0] ad; } r_t;
  function automatic r_t f(r_t r);
    r.id = {4'b0, r.id[0 +: C.u.w]};
    return r;
  endfunction
  r_t a, b;
  assign a = '{id: i, ad: i};
  always_comb b = f(a);
  assign o = b.id;
endmodule
