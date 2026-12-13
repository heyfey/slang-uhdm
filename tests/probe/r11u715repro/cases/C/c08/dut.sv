package cfgp;
  typedef struct packed { logic [7:0] a; logic b; } cfg_t;
  function automatic cfg_t mk();
    cfg_t c;
    c.a = 8'd5;
    c.b = 1'b1;
    return c;
  endfunction
  localparam cfg_t CFG = mk();
  localparam logic [8:0] V = 9'd11;
endpackage
module child #(parameter cfgp::cfg_t P = cfgp::CFG) (output logic o);
  assign o = P.b;
endmodule
module dut (output logic o);
  child #(.P(cfgp::CFG)) u_child (.o(o));
endmodule
