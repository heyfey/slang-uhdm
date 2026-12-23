package pk;
  typedef enum logic [1:0] { K0, K1, K2 } k_t;
  typedef struct packed { int unsigned idx; logic [31:0] lo; logic [31:0] hi; } rule_t;
  typedef struct packed { logic f; logic [6:0] g; } small_t;
  typedef struct packed { k_t k; logic [5:0] v; } en_t;
  typedef rule_t pkg_alias_t;
endpackage
module dut (output logic [191:0] a, output logic [287:0] b, output logic [191:0] c, output logic [15:0] d, e, output logic [383:0] f,
            output logic [191:0] g, output logic [95:0] h, output logic [31:0] i, output logic [15:0] j, output logic [191:0] k);
  typedef pk::rule_t r_t;
  typedef r_t rr_t;
  typedef pk::small_t s_t;
  typedef pk::en_t e_t;
  localparam r_t [1:0] A = '{'{idx: 32'd0, lo: 32'h1000, hi: 32'h2000}, '{idx: 32'd1, lo: 32'h0, hi: 32'h800}};
  localparam r_t [2:0] B = '{'{idx: 32'd2, lo: 32'd3, hi: 32'd4}, '{idx: 32'd1, lo: 32'd5, hi: 32'd6}, '{idx: 32'd0, lo: 32'd7, hi: 32'd8}};
  localparam r_t [0:1] C = '{'{idx: 32'd0, lo: 32'd1, hi: 32'd2}, '{idx: 32'd1, lo: 32'd3, hi: 32'd4}};
  localparam s_t [1:0] D = '{'{f: 1'b1, g: 7'd5}, '{f: 1'b0, g: 7'd9}};
  localparam e_t [1:0] E = '{'{k: pk::K2, v: 6'd1}, '{k: pk::K1, v: 6'd2}};
  localparam r_t [1:0][1:0] F = '{'{'{idx: 32'd0, lo: 32'd1, hi: 32'd2}, '{idx: 32'd1, lo: 32'd3, hi: 32'd4}}, '{'{idx: 32'd2, lo: 32'd5, hi: 32'd6}, '{idx: 32'd3, lo: 32'd7, hi: 32'd8}}};
  localparam rr_t [1:0] G = '{'{idx: 32'd4, lo: 32'd1, hi: 32'd2}, '{idx: 32'd5, lo: 32'd3, hi: 32'd4}};
  localparam r_t [1:0] H = '{'{idx: 32'd7, lo: 32'd8, hi: 32'd9}, '{idx: 32'd7, lo: 32'd8, hi: 32'd9}};
  localparam r_t [1:0] I = '{'{32'd1, 32'd2, 32'd3}, '{32'd4, 32'd5, 32'd6}};
  localparam s_t [1:0] J = '{'{f: 1'b1, g: 7'd1}, '{f: 1'b1, g: 7'd2}};
  localparam pk::pkg_alias_t [1:0] K = '{'{idx: 32'd9, lo: 32'd1, hi: 32'd2}, '{idx: 32'd8, lo: 32'd3, hi: 32'd4}};
  assign a = A;
  assign b = B;
  assign c = C;
  assign d = D;
  assign e = E;
  assign f = F;
  assign g = G;
  assign h = H[0];
  assign i = I[1].lo;
  assign j = {J[1], J[0]};
  assign k = K;
endmodule
