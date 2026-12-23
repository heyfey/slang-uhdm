package pkg;
  typedef struct packed { logic [3:0] en; } cfg_t;
  typedef struct packed { logic [1:0] phase; cfg_t cfg; } attr_t;
  parameter attr_t A = '{ phase: 2'd1, cfg: '{ en: 4'h6 } };
endpackage
module top import pkg::*; (output attr_t o);
  function automatic attr_t get(); return A; endfunction
  assign o = get();
endmodule
