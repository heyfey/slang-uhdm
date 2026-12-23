package q;
  typedef enum logic [1:0] {SM, MD, LG} sz_e;
  typedef struct packed { int unsigned X; int unsigned Y; sz_e S; logic [1:0][3:0] arr; } cfg_t;
  localparam cfg_t DEF = '{X: 8, Y: 4, S: MD, arr: 8'h42};
endpackage
interface chan #(parameter q::cfg_t C = q::DEF);
  localparam int unsigned SUM = (C.X + C.Y) * 2;
  localparam int unsigned LOG = $clog2(C.X);
  localparam int unsigned PICK = (C.S == q::MD) ? C.X : C.Y;
  localparam logic [3:0] EL = C.arr[1];
  localparam q::sz_e SZ = C.S;
  localparam int unsigned PLAIN = C.Y;
  logic [SUM-1:0] wide;
  logic [LOG-1:0] idx;
  logic [PICK-1:0] pk;
  logic [PLAIN-1:0] pl;
endinterface
module leaf (chan ch, output logic [3:0] o);
  assign o = ch.wide[3:0] ^ ch.EL ^ {1'b0, ch.idx} ^ ch.pl ^ ch.pk[3:0] ^ {2'b0, ch.SZ};
endmodule
module top (input logic [23:0] d, output logic [3:0] o);
  chan c ();
  assign c.wide = d;
  assign c.idx = d[2:0];
  assign c.pk = d[7:0];
  assign c.pl = d[3:0];
  leaf l (.ch(c), .o(o));
endmodule
