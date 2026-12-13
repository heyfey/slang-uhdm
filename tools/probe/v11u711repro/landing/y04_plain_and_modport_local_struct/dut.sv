typedef struct packed { int unsigned W; logic [3:0] k; } ucfg_t;
package q;
  typedef struct packed { int unsigned W; } cfg_t;
  localparam cfg_t DEF = '{W: 8};
endpackage
interface chan #(parameter q::cfg_t C = q::DEF);
  localparam ucfg_t U = '{W: 4, k: 4'h9};
  localparam int unsigned BY = C.W / 4;
  localparam int unsigned UW = U.W;
  localparam logic [3:0] UK = U.k;
  logic [BY-1:0] en;
  logic [UW-1:0] uu;
  modport m (input en, input uu);
endinterface
module plain (chan ch, output logic o);
  assign o = ^ch.en ^ ch.UK[0];
endmodule
module viamp (chan.m ch, output logic o);
  assign o = ^ch.uu;
endmodule
module holder #(parameter q::cfg_t MC = q::DEF) (output logic [7:0] w);
  localparam int unsigned MW = MC.W;
  assign w = MW[7:0];
endmodule
module top (input logic [3:0] e, output logic o0, o1, o2, output logic [7:0] w);
  chan c ();
  chan #(.C('{W: 16})) d ();
  assign c.en = e[1:0];
  assign c.uu = e;
  assign d.en = e;
  assign d.uu = e;
  plain p0 (.ch(c), .o(o0));
  viamp p1 (.ch(c), .o(o1));
  plain p2 (.ch(d), .o(o2));
  holder h (.w(w));
endmodule
