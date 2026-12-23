package pa;
  typedef logic [3:0] c_t;
  typedef struct packed { logic [1:0] x; } aa_t;
  typedef enum logic [1:0] { M0, M1 } m_t;
endpackage
package pb;
  typedef logic [7:0] b_t;
  typedef struct packed { logic y; } zz_t;
endpackage
interface bus_if import pa::*; import pb::*; (input logic clk);
  typedef logic [5:0] d_t;
  typedef struct packed { c_t c; b_t b; } ab_t;
  typedef enum logic { K0, K1 } k_t;
  c_t c;
  b_t b;
  d_t d;
  aa_t aa;
  zz_t zz;
  m_t m;
  ab_t ab;
  k_t k;
  modport src (output c, b, d, aa, zz, m, ab, k);
  modport dst (input c, b, d, aa, zz, m, ab, k);
endinterface
module mod_ctl import pa::*; import pb::*; (input c_t ci, input b_t bi, output logic [11:0] o);
  typedef logic [5:0] d_t;
  typedef struct packed { c_t c; b_t b; } ab_t;
  ab_t ab;
  d_t d;
  assign ab = '{c: ci, b: bi};
  assign d = ab.b[5:0];
  assign o = {ab.c, ab.b} ^ {6'b0, d};
endmodule
module drv (bus_if.src s, input logic [3:0] i);
  assign s.c = i;
  assign s.b = {i, i};
  assign s.d = {2'b0, i};
  assign s.aa = '{x: i[1:0]};
  assign s.zz = '{y: i[0]};
  assign s.m = pa::M1;
  assign s.ab = '{c: i, b: 8'h5A};
endmodule
module top (input logic clk, input logic [3:0] i, output logic [11:0] o0, o1);
  bus_if b0 (.clk(clk));
  drv u (.s(b0), .i(i));
  assign o0 = {b0.ab.c, b0.ab.b};
  mod_ctl mc (.ci(b0.c), .bi(b0.b), .o(o1));
endmodule
