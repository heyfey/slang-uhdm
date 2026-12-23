// the same, first actual a $bits of a struct port member
package cfg_pkg;
  typedef struct packed { int unsigned A; int unsigned D; } cfg_t;
  function automatic cfg_t mk(int unsigned A, int unsigned D);
    mk = '{A: A, D: D};
  endfunction
endpackage
module dut (input struct packed { logic [4:0] paddr; logic psel; } r_i, output logic [31:0] y);
  localparam cfg_pkg::cfg_t Cfg = cfg_pkg::mk($bits(r_i.paddr), 32);
  assign y = Cfg.D;
endmodule
