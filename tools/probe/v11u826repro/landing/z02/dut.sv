package a_pkg;
  parameter int unsigned AW = 5;
  typedef logic [2:0] id_t;
  typedef id_t        alias_t;
  typedef struct packed {
    id_t    id;
    alias_t al;
  } hdr_t;
  parameter hdr_t HDR_DEFAULT = '{id: 3'd1, al: 3'd2};
  parameter logic [AW-1:0] MASK [2] = '{5'h1f, 5'h03};
endpackage

package b_pkg;
  import a_pkg::*;
  typedef struct packed {
    logic              en;
    hdr_t              h;
    a_pkg::id_t        id2;
    logic [AW-1:0]     addr;
  } req_t;
  parameter req_t REQ_DEFAULT = '{
    en: 1'b1,
    h: HDR_DEFAULT,
    id2: 3'd7,
    addr: '0
  };
  parameter req_t REQ_Q = '{
    en: 1'b0,
    h: a_pkg::HDR_DEFAULT,
    id2: 3'd0,
    addr: '1
  };
  parameter req_t REQS [2] = '{REQ_DEFAULT, REQ_Q};
  parameter logic [AW*2-1:0] WIDE [a_pkg::AW-3] = '{10'd1, 10'd2};
endpackage

module sub #(parameter b_pkg::req_t INIT = b_pkg::REQ_DEFAULT) (output b_pkg::req_t r);
  assign r = INIT;
endmodule

module top (output logic o);
  import b_pkg::*;
  req_t r0, r1;
  sub             u0 (.r(r0));
  sub #(.INIT(REQ_Q)) u1 (.r(r1));
  assign o = r0.en ^ r1.en ^ WIDE[0][0] ^ REQS[1].en;
endmodule
