package cfg_a;
  typedef struct packed { logic [3:0] w; logic [7:0] base; bit en; } s_t;
  localparam int unsigned AW = cfg_b::DEPTH + 1;
  localparam s_t S0 = '{w: 4'(cfg_b::DEPTH), base: cfg_c::BASE, en: cfg_b::EN};
  typedef logic [cfg_b::DEPTH-1:0] v_t;
  typedef enum logic [1:0] {IDLE = cfg_b::MODE_A, RUN = cfg_b::MODE_B} st_t;
  function automatic int unsigned f(int unsigned x);
    return x + cfg_c::BASE;
  endfunction
endpackage
package cfg_c;
  localparam logic [7:0] BASE = 8'h40;
endpackage
package cfg_b;
  localparam int unsigned DEPTH = 4;
  localparam bit EN = 1'b1;
  typedef enum logic [1:0] {MODE_A = 2'd1, MODE_B = 2'd2} mode_t;
  localparam int unsigned TOTAL = DEPTH + cfg_c::BASE;
endpackage
module y01 (input cfg_a::v_t i, output logic [7:0] o, output cfg_a::st_t st);
  localparam cfg_a::s_t L = cfg_a::S0;
  assign o = L.base + cfg_a::f(cfg_a::AW) + i + cfg_b::TOTAL[7:0];
  assign st = cfg_a::RUN;
endmodule
