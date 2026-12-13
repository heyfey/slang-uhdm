package cfgp;
  typedef struct packed { logic [7:0] a; logic b; } cfg_t;
  function automatic cfg_t mk();
    cfg_t c;
    c.a = 8'd5;
    c.b = 1'b1;
    return c;
  endfunction
  localparam cfg_t CFG = mk();
endpackage
module child import cfgp::*; #(parameter cfg_t P = cfgp::CFG) (output logic o);
  assign o = P.b;
endmodule
module dut import cfgp::*; #(parameter cfg_t CFG = cfgp::CFG) (output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    child #(.P(CFG)) u (.o(o[i]));
  end
endmodule
