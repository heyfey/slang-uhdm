package p;
  typedef struct packed { int unsigned XLEN; int unsigned DEPTH; } cfg_t;
  typedef struct packed { logic [7:0] y; logic [3:0] z; } st_t;
endpackage
module leaf #(parameter p::cfg_t Cfg = '{XLEN: 8, DEPTH: 4})
            (output p::st_t o, output p::st_t o2, output logic [7:0] w, output p::st_t o3);
  import p::*;
  localparam int unsigned W = 8;
  localparam st_t I = '{y: Cfg.XLEN'(2), z: Cfg.DEPTH'(3)};
  localparam st_t J = '{y: 8'(5), z: Cfg.DEPTH'(1)};
  localparam st_t K = '{y: W'(7), z: 4'(2)};
  localparam st_t L = '{default: Cfg.DEPTH'(1)};
  assign o = I;
  assign o2 = J;
  assign w = I.y;
  assign o3 = K;
  wire st_t n = L;
endmodule
module dut(output p::st_t a, output p::st_t b, output p::st_t c, output p::st_t d,
           output logic [7:0] w0, output logic [7:0] w1,
           output p::st_t e, output p::st_t f);
  leaf u0(.o(a), .o2(b), .w(w0), .o3(e));
  leaf #(.Cfg('{XLEN: 8, DEPTH: 4})) u1(.o(c), .o2(d), .w(w1), .o3(f));
endmodule
