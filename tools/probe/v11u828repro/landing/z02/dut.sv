package a_pkg;
  typedef struct packed {
    logic [3:0] hi;
    logic [3:0] lo;
  } nib_t;
  typedef struct {
    int unsigned w;
    bit          en;
  } opt_t;
  localparam nib_t NIB_DEF = '{hi: 4'h3, lo: 4'hc};
  localparam opt_t OPT_DEF = '{w: 8, en: 1'b1};
  localparam opt_t OPT_SEL = '{w: 4, en: 1'b0};
endpackage

package b_pkg;
  import a_pkg::*;
  typedef struct packed {
    nib_t       n;
    logic [1:0] k;
  } wrap_t;
  typedef struct {
    opt_t        o;
    opt_t        p;
    int unsigned z;
  } both_t;
  localparam wrap_t WRAP_DEF  = '{n: NIB_DEF, k: 2'b10};
  localparam both_t BOTH_DEF  = '{o: OPT_DEF, p: OPT_SEL, z: 1};
  localparam both_t BOTH_MIX  = '{o: OPT_DEF, p: '{w: 2, en: 1'b1}, z: OPT_DEF.w};
  localparam opt_t  LOCAL_OPT = '{w: 16, en: 1'b0};
  localparam both_t BOTH_LOC  = '{o: LOCAL_OPT, p: LOCAL_OPT, z: 0};
endpackage

module leaf
  import a_pkg::*;
#(
  parameter int unsigned W = OPT_SEL.w
)(
  output logic [W-1:0] q
);
  assign q = '0;
endmodule

module mid
  import b_pkg::*;
#(
  parameter both_t B = BOTH_DEF
)(
  output logic [7:0] q
);
  wrap_t w;
  assign w = WRAP_DEF;
  assign q = {w.n.hi, w.n.lo};
endmodule

module unused #(
  parameter int unsigned DEPTH [3]
)(
  output logic q
);
  assign q = DEPTH[0][0];
endmodule

module top (output logic [7:0] q, output logic [3:0] r);
  mid  u_mid  (.q(q));
  leaf u_leaf (.q(r));
endmodule
