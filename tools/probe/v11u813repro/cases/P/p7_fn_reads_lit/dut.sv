package rd;
  localparam eq::rec_t C = '{f: eq::K1, g: 3};
endpackage
package eq;
  typedef enum int {K0, K1} st_e;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
package fp;
  function automatic eq::rec_t pass(eq::rec_t r);
    eq::rec_t t;
    t = r;
    t.g = r.g + 1;
    return t;
  endfunction
endpackage
module top #(parameter eq::rec_t Q = fp::pass(rd::C)) (output int o);
  assign o = Q.g;
endmodule
