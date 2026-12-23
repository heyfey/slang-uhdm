package cfgp;
  typedef struct packed { logic [3:0] w; logic e; } ucfg_t;
  typedef struct packed { ucfg_t u; logic [3:0] a; } cfg_t;
  function automatic ucfg_t mkU();
    ucfg_t c;
    c.w = 4'd3;
    c.e = 1'b1;
    return c;
  endfunction
  function automatic cfg_t mk(input ucfg_t u);
    cfg_t c;
    c.u = u;
    c.a = 4'd6;
    return c;
  endfunction
  localparam ucfg_t UC = mkU();
  localparam cfg_t CFG = mk(UC);
endpackage
module child import cfgp::*; #(parameter cfg_t P = cfgp::CFG) (output logic o);
  assign o = P.u.e;
endmodule
module dut import cfgp::*; #(parameter cfg_t CFG = cfgp::CFG) (output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    child #(.P(CFG)) u_child (.o(o[i]));
  end
endmodule
