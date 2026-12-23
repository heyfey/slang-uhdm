package cfgp;
  typedef struct packed {
    logic [3:0] x;
    logic       y;
  } in_t;
  typedef struct packed {
    in_t        n;
    logic [3:0] z;
  } mid_t;
  typedef struct packed {
    mid_t       m;
    logic [7:0] w;
  } cfg_t;
  function automatic in_t mkIn(input logic [3:0] s);
    in_t c;
    c.x = s;
    c.y = 1'b1;
    return c;
  endfunction
  function automatic mid_t mkMid(input in_t n);
    mid_t c;
    c.n = n;
    c.z = 4'd7;
    return c;
  endfunction
  function automatic cfg_t mk(input mid_t m);
    cfg_t c;
    c.m = m;
    c.w = 8'd200;
    return c;
  endfunction
  localparam in_t  In0  = mkIn(4'd3);
  localparam mid_t Mid0 = mkMid(In0);
  localparam cfg_t CFG  = mk(Mid0);
  localparam in_t  In1  = mkIn(4'd9);
  localparam mid_t Mid1 = mkMid(In1);
  localparam cfg_t CFG2 = mk(Mid1);
endpackage
module child
  import cfgp::*;
#(
    parameter cfg_t P = cfgp::CFG
) (
    input  logic i,
    output logic o
);
  assign o = i ^ P.m.n.y ^ P.w[0];
endmodule
module dut (input logic i, output logic o);
  child #(.P(cfgp::CFG2)) c0 (.i(i), .o(o));
endmodule
