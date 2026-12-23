package cfgp;
  typedef struct packed { logic [7:0] a; logic b; } cfg_t;
  function automatic cfg_t build();
    cfg_t c;
    c.a = 8'd5;
    c.b = 1'b1;
    return c;
  endfunction
  localparam cfg_t CFG = build();
endpackage
module child import cfgp::*; #(parameter cfg_t CFG2 = cfgp::CFG) (output logic y);
  assign y = CFG2.b;
endmodule
module dut (output logic y);
  child u (.y(y));
endmodule
