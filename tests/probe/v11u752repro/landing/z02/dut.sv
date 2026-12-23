package mb_pkg;
  typedef enum logic [3:0] { MbTrue = 4'h5, MbFalse = 4'hA } mb_t;
  typedef logic [7:0] byte_t;
  typedef struct packed { logic a; byte_t b; } pair_t;
endpackage
module shadow import mb_pkg::*; (
  input  mb_t         en_i,
  input  byte_t       data_i,
  input  logic [3:0]  plain_i,
  output pair_t       pair_o,
  output mb_t         en_o
);
  typedef struct packed {
    mb_t        en;
    byte_t      data;
    pair_t      pr;
    logic [3:0] plain;
  } dly_t;
  dly_t q;
  logic unused;
  assign unused = '0;
  assign q = '{en: en_i, data: data_i, pr: '{a: 1'b0, b: data_i}, plain: plain_i};
  assign pair_o = q.pr;
  assign en_o = q.en;
endmodule
module used import mb_pkg::*; (input mb_t en_i, input byte_t data_i, output byte_t data_o);
  typedef struct packed { mb_t en; byte_t data; } rec_t;
  rec_t r;
  logic z;
  assign z = '0;
  assign r = '{en: en_i, data: data_i};
  assign data_o = r.data;
endmodule
module top import mb_pkg::*; #(parameter bit Lockstep = 1'b0) (input mb_t en, input byte_t d, output byte_t o, output byte_t o2);
  used u0 (.en_i(en), .data_i(d), .data_o(o));
  used u1 (.en_i(en), .data_i(d), .data_o(o2));
  if (Lockstep) begin : g_ls
    pair_t p;
    mb_t   e;
    shadow u_sh (.en_i(en), .data_i(d), .plain_i(4'h0), .pair_o(p), .en_o(e));
  end
endmodule
