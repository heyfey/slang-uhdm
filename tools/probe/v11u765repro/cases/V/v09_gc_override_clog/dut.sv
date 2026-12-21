module gchild(output int a);
   parameter  int W = 1;
   assign a = W;
endmodule
module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   gchild #(.W($clog2(Depth))) g (.a(a));
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
