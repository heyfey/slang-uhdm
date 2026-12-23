package cfgp;
  typedef struct packed { logic [7:0] a; logic b; } cfg_t;
  function automatic cfg_t mk();
    mk = '{a: 8'd5, b: 1'b0};
    mk.b = 1'b1;
  endfunction
  localparam cfg_t CFG = mk();
endpackage
module child import cfgp::*; #(parameter cfg_t P = cfgp::CFG) (output logic o);
  assign o = P.b;
endmodule
module dut import cfgp::*; #(parameter cfg_t CFG = cfgp::CFG) (output logic o);
  child #(.P(CFG)) u (.o(o));
endmodule
