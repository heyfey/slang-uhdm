// package struct (> 64 bits) via a copying function, used as a module parameter default
package p;
  typedef struct packed { logic [31:0] A; logic [31:0] B; logic [15:0] C; } cfg_t;
  localparam cfg_t BASE = '{A: 32'd1, B: 32'd2, C: 16'h00A5};
  function automatic cfg_t build(cfg_t c);
    build = c;
    build.C = c.C | 16'h1000;
  endfunction
  localparam cfg_t CFG_FN = build(BASE);
endpackage
module child #(parameter p::cfg_t Cfg = p::CFG_FN) (output logic [15:0] o);
  assign o = Cfg.C;
endmodule
module top(output logic [15:0] o);
  child u(.o(o));
endmodule
