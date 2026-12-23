module child(output int a);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   parameter  int Depth = Info.x;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
