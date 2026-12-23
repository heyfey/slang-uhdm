`define TG(Q, I) Q``.value[I]
package p;
  typedef struct packed { logic [3:0] value; } s_t;
  function automatic logic f(s_t rq); return `TG(rq, 3); endfunction
endpackage
module top(output logic y);
  assign y = p::f(4'h8);
endmodule
