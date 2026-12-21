module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   localparam int W = 32;
   parameter info_t Info = W'(10);
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
