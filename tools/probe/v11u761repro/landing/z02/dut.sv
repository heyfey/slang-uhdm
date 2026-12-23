package cfg_pkg;
  typedef enum logic [1:0] { M_OFF = 2'b00, M_TOR = 2'b01, M_NA4 = 2'b10 } mode_e;
  typedef struct packed {
    logic  lock;
    mode_e mode;
    logic  exec;
    logic  write;
    logic  read;
  } cfg_t;
  typedef struct packed {
    logic [3:0] hi;
    logic [3:0] lo;
  } pair_t;
endpackage
module zeta import cfg_pkg::*; (input cfg_t c_i, output logic o);
  function automatic logic allowed(cfg_t cfg, logic w);
    return w ? cfg.write : cfg.read;
  endfunction
  assign o = allowed(c_i, 1'b1);
endmodule
module alpha import cfg_pkg::*; (input cfg_t c_i, input pair_t p_i, output logic o);
  function automatic logic locked(cfg_t cfg);
    return cfg.lock;
  endfunction
  function automatic logic [3:0] low(pair_t p);
    return p.lo;
  endfunction
  logic [3:0] lw;
  assign lw = low(p_i);
  assign o = locked(c_i) ^ lw[0];
endmodule
module mid import cfg_pkg::*; (input cfg_t c_i, input pair_t p_i, output logic o);
  task automatic chk(input cfg_t cfg, input pair_t pp, output logic r);
    r = cfg.exec & pp.hi[0];
  endtask
  logic r;
  always_comb chk(c_i, p_i, r);
  assign o = r;
endmodule
module top;
  import cfg_pkg::*;
  cfg_t c;
  pair_t p;
  logic a, z, m;
  alpha u_a (.c_i(c), .p_i(p), .o(a));
  zeta  u_z (.c_i(c), .o(z));
  mid   u_m (.c_i(c), .p_i(p), .o(m));
endmodule
