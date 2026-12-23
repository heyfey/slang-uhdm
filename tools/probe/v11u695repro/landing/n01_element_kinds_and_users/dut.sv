package p;
  typedef logic [7:0] ele_t;
  typedef ele_t [1:0] sh_t;
  typedef ele_t [1:0][2:0] sh2_t;
  typedef struct packed { logic a; logic [2:0] b; } st_t;
  typedef st_t [3:0] sta_t;
  typedef enum logic [1:0] { E0, E1, E2 } en_t;
  typedef en_t [2:0] ena_t;
  typedef sh_t [1:0] chain_t;
endpackage
module leaf #(parameter p::sh_t INIT = '0)
    (input p::sh_t r, input p::sta_t s, output p::sh_t o, output p::sta_t so);
  p::sh_t v;
  p::sh2_t v2;
  p::ena_t ve;
  p::chain_t vc;
  typedef struct packed { p::sh_t m; logic k; } w_t;
  w_t w;
  assign v = r ^ INIT;
  assign v2 = {3{r}};
  always_comb begin
    ve[0] = p::E0;
    ve[1] = p::E1;
    ve[2] = p::en_t'(r[1:0]);
  end
  assign vc = {r, r};
  assign w = '{m: v, k: 1'b1};
  always_comb begin
    o = v;
    o[0] = v[1] ^ w.m[0] ^ v2[1][2] ^ vc[1][0] ^ {6'b0, ve[2]};
  end
  assign so = s;
endmodule
module top (input p::sh_t r, input p::sta_t s, output p::sh_t o0, o1, o2, output p::sta_t s0, s1, s2);
  leaf u0 (r, s, o0, s0);
  leaf #(.INIT(16'h1234)) u1 (r, s, o1, s1);
  leaf u2 (~r, s, o2, s2);
endmodule
