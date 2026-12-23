package cfgp;
  typedef struct packed {
    logic [7:0] a;
    logic [7:0] b;
    logic       e;
  } cfg_t;
  function automatic cfg_t mk(input logic [7:0] s);
    cfg_t c;
    c.a = s;
    c.b = 8'h3C;
    c.e = 1'b1;
    return c;
  endfunction
  localparam cfg_t CFG  = mk(8'd5);
  localparam cfg_t CFG2 = mk(8'd9);
endpackage
interface cbus
  import cfgp::*;
#(
    parameter cfg_t CFG = cfgp::CFG
);
  logic e;
  assign e = CFG.e;
endinterface
module dut (output logic [3:0] o);
  for (genvar g = 0; g < 3; g++) begin : gf
    cbus #(.CFG(cfgp::CFG2)) b ();
    assign o[g] = b.e;
  end
  cbus b3 ();
  assign o[3] = b3.e;
endmodule
