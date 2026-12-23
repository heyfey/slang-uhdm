module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   localparam int K = 10;
   parameter info_t Info = info_t'(K);
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
