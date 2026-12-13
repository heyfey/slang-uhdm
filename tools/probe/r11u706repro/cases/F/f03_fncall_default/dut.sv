package cp;
  typedef struct packed { bit u; int unsigned dw; } cfg_t;
  function automatic cfg_t mk(int unsigned dw);
    mk = '{u: 1'b0, dw: dw};
  endfunction
  localparam cfg_t DEF = mk(32);
endpackage
module dut #(parameter cp::cfg_t Cfg = cp::mk(32)) (output logic [31:0] w_o);
  assign w_o = Cfg.dw;
endmodule
