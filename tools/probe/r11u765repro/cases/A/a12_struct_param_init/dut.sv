module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter info_t Base = info_t'(10);
   parameter info_t Info = Base;
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
