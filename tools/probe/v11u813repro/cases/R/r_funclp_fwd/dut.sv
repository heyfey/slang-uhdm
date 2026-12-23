package rd;
  function automatic int mk();
    localparam eq::rec_t L = '{f: eq::K1, g: 3};
    return L.g;
  endfunction
endpackage
package eq;
  typedef enum {K0, K1} st_e;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
module top(output int o);
  assign o = 0;
endmodule
