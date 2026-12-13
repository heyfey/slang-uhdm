package cfgp;
  typedef struct packed {
    logic [3:0] x;
    logic [3:0] y;
  } in_t;
  typedef struct packed {
    in_t        u;
    logic [7:0] w;
  } cfg_t;
  function automatic in_t mkIn();
    in_t c;
    c.x = 4'd3;
    c.y = 4'hF;
    return c;
  endfunction
  function automatic cfg_t mk(input in_t u);
    cfg_t c;
    c.u = u;
    c.w = 8'd200;
    return c;
  endfunction
  localparam in_t  In0  = mkIn();
  localparam cfg_t CFG  = mk(In0);
  localparam cfg_t CFG2 = mk(In0);
endpackage
module child
  import cfgp::*;
#(
    parameter cfg_t P = cfgp::CFG
) (
    input  logic i,
    output logic o
);
  assign o = i ^ P.w[0] ^ P.u.y[0];
endmodule
module dut (input logic i, output logic o);
  child #(.P(cfgp::CFG2)) c0 (.i(i), .o(o));
endmodule
