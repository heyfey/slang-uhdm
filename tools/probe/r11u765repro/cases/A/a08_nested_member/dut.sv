module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o);
   typedef struct packed { int x; } in_t;
   typedef struct packed { in_t i; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.i.x;
   child #(.Depth(N)) u (.a(o));
endmodule
