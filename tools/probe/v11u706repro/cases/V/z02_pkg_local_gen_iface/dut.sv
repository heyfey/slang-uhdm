package pk;
  typedef struct packed { logic [7:0] a; logic [3:0] c; } cfg_t;
  function automatic cfg_t mk(input int k);
    cfg_t r;
    r.a = 8'(k * 3);
    r.c = 4'(k);
    return r;
  endfunction
  parameter cfg_t PCFG = mk(5);
endpackage
interface bus_if #(parameter pk::cfg_t ICFG = pk::mk(2));
  logic [7:0] a;
  logic [3:0] c;
  assign a = ICFG.a;
  assign c = ICFG.c;
endinterface
module top #(parameter pk::cfg_t TCFG = pk::mk(7), parameter bit EN = 1'b1) (
  output logic [7:0] o_pkg, o_loc, o_top, o_imp,
  output logic [7:0] o_gen [2],
  output logic [3:0] o_c);
  import pk::*;
  localparam cfg_t LCFG = mk(9);
  localparam cfg_t DCFG = TCFG;
  assign o_pkg = pk::PCFG.a;
  assign o_imp = PCFG.a;
  assign o_loc = LCFG.a;
  assign o_top = DCFG.a;
  bus_if b0 ();
  bus_if #(.ICFG(pk::mk(4))) b1 ();
  if (EN) begin : g_en
    for (genvar i = 0; i < 2; i++) begin : g_i
      localparam cfg_t GCFG = mk(i + 1);
      assign o_gen[i] = GCFG.a;
    end
    assign o_c = TCFG.c;
  end
endmodule
