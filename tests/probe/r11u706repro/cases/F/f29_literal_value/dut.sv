package cp;
  typedef struct packed { bit ua; int unsigned aw; } opt_t;
  localparam opt_t MOPT = '{ua: 1'b0, aw: 3};
  typedef struct packed { bit u; int unsigned dw; opt_t o; } cfg_t;
  function automatic cfg_t mk(int unsigned dw, opt_t o);
    mk = '{u: 1'b0, dw: dw, o: o};
  endfunction
  localparam cfg_t DEF = mk(32, MOPT);
endpackage
module dut #(parameter cp::cfg_t Cfg = 66'h0_0000_0080_0000_0003) (output logic [31:0] w_o);
  assign w_o = Cfg.dw;
endmodule
