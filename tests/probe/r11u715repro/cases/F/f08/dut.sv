package cfgp;
  typedef struct packed { logic [63:0] a; logic [7:0] w; logic b; } cfg_t;
  function automatic cfg_t mk();
    cfg_t c;
    c.a = 8'd5;
    c.w = 8'd9;
    c.b = 1'b1;
    return c;
  endfunction
  localparam cfg_t CFG = mk();
endpackage
module child import cfgp::*; #(parameter cfg_t P = cfgp::CFG) (output logic o);
  assign o = P.b;
endmodule
module dut import cfgp::*; #(parameter cfg_t CFG = cfgp::CFG) (output logic o);
  child #(.P(CFG)) u (.o(o));
endmodule
