package eq;
  typedef enum {K0, K1} st_e;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
package rd;
  function automatic eq::rec_t mk();
    return '{f: eq::K1, g: 3};
  endfunction
endpackage
module top(output int o);
  assign o = 0;
endmodule
