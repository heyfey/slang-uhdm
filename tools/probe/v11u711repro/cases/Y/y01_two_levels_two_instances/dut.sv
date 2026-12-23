package q;
  typedef struct packed { int unsigned W; int unsigned D; } mem_t;
  typedef struct packed { mem_t M; logic [3:0] tag; } lvl_t;
  typedef struct packed { lvl_t L; int unsigned N; } cfg_t;
  localparam cfg_t DEF = '{L: '{M: '{W: 16, D: 4}, tag: 4'h3}, N: 2};
  localparam cfg_t ALT = '{L: '{M: '{W: 8, D: 8}, tag: 4'h5}, N: 3};
endpackage
interface chan #(parameter q::cfg_t C = q::DEF, parameter int unsigned HW = C.L.M.W / 2);
  localparam int unsigned DW = C.L.M.W;
  localparam int unsigned NN = C.N;
  localparam logic [3:0] TG = C.L.tag;
  logic [DW-1:0] data;
  logic [HW-1:0] half;
  logic [NN-1:0] sel;
endinterface
module leaf (chan ch, output logic [7:0] o);
  assign o = ch.data[7:0] ^ {4'b0, ch.TG};
endmodule
module mid (chan ch, output logic [7:0] o, output logic [3:0] h);
  leaf l (.ch(ch), .o(o));
  assign h = ch.half[3:0];
endmodule
module top (input logic [15:0] d, output logic [7:0] o0, o1, o2, output logic [3:0] h0, h1);
  chan a ();
  chan #(.C(q::ALT)) b ();
  assign a.data = d;
  assign b.data = d[7:0];
  assign a.half = d[7:0];
  assign b.half = d[3:0];
  mid m0 (.ch(a), .o(o0), .h(h0));
  mid m1 (.ch(b), .o(o1), .h(h1));
  leaf l2 (.ch(a), .o(o2));
endmodule
