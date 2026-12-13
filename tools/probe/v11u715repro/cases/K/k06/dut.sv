package cfgp;
  typedef struct packed {
    logic [7:0] a;
    logic [7:0] b;
    logic       e;
  } cfg_t;
  function automatic cfg_t mk(input logic [7:0] s);
    cfg_t c;
    c.a = s;
    c.b = '1;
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
module dut #(parameter bit SEL = 1'b1) (input logic i, output logic [4:0] o);
  if (SEL) begin : gi
    child #(.CFG(cfgp::CFG2)) c (.i(i), .o(o[0]));
  end else begin : ge
    child c (.i(i), .o(o[0]));
  end
  for (genvar g = 0; g < 3; g++) begin : gf
    child #(.CFG(cfgp::CFG2)) c (.i(i), .o(o[g+1]));
  end
  child c4 (.i(i), .o(o[4]));
endmodule
