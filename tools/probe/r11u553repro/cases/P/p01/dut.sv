// a package function returning a struct pattern, literal actuals
package cfg_pkg;
  typedef struct packed { int unsigned A; int unsigned D; } cfg_t;
  function automatic cfg_t mk(int unsigned A, int unsigned D);
    mk = '{A: A, D: D};
  endfunction
endpackage
module dut (output logic [31:0] y);
  localparam cfg_pkg::cfg_t Cfg = cfg_pkg::mk(5, 32);
  assign y = Cfg.D;
endmodule
