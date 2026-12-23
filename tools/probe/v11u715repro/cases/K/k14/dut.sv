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
module child
  import cfgp::*;
#(
    parameter cfg_t CFG = cfgp::CFG
) (
    input  logic i,
    output logic o
);
  assign o = i ^ CFG.e ^ CFG.a[0];
endmodule
module child2
  import cfgp::*;
#(
    parameter cfg_t CFG = cfgp::CFG
) (
    input  logic i,
    output logic o
);
  assign o = i ^ CFG.e ^ CFG.a[0];
endmodule
module dut (input logic i, output logic [1:0] o);
  child  #(.CFG(cfgp::CFG2)) c0 (.i(i), .o(o[0]));
  child2 #(.CFG(cfgp::CFG2)) c1 (.i(i), .o(o[1]));
endmodule
