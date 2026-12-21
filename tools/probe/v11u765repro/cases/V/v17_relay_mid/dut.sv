module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module mid(output int a);
   parameter  int D = 5;
   child #(.Depth(D)) c (.a(a));
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   mid #(.D(N)) m (.a(o));
endmodule
