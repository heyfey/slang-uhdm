module gchild(input int w, output int a);
   assign a = w;
endmodule
module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   gchild g (.w($clog2(Depth)), .a(a));
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
