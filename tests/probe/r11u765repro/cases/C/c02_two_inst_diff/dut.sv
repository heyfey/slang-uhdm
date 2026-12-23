module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o, output int p);
   typedef struct packed { int x; int y; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   localparam int M = Info.y;
   child #(.Depth(N)) u (.a(o));
   child #(.Depth(M)) v (.a(p));
endmodule
