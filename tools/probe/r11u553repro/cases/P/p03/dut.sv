// the same through a type-parameter port (TypeParamPortBits shape)
package cfg_pkg;
  typedef struct packed { int unsigned A; int unsigned D; } cfg_t;
  function automatic cfg_t mk(int unsigned A, int unsigned D);
    mk = '{A: A, D: D};
  endfunction
endpackage
module wrap #(parameter type req_t = logic) (input req_t r_i, output logic [31:0] y);
  localparam cfg_pkg::cfg_t Cfg = cfg_pkg::mk($bits(r_i.paddr), 32);
  assign y = Cfg.D;
endmodule
module dut (input logic [4:0] a, output logic [31:0] y);
  typedef struct packed { logic [4:0] paddr; logic psel; } req_t;
  req_t r;
  assign r = '{paddr: a, psel: 1'b1};
  wrap #(.req_t(req_t)) u (.r_i(r), .y(y));
endmodule
