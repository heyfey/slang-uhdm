// The indexed part select on a plain variable (no member path).
package p;
  typedef struct packed { int unsigned w; int unsigned o; } u_t;
  typedef struct packed { u_t u; int unsigned d; } c_t;
endpackage
module dut #(parameter p::c_t C = '{u: '{w: 4, o: 7}, d: 9}) (input logic [7:0] i, output logic [7:0] o);
  function automatic logic [7:0] f(logic [7:0] r);
    r = {1'b0, r[0 +: C.u.w-1]};
    return r;
  endfunction
  assign o = f(i);
endmodule
