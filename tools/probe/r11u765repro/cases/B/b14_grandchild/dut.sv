module gchild(output int a);
   parameter  int D = 999;
   localparam int Aw = $clog2(D);
   assign a = Aw;
endmodule
module child(output int a);
   parameter  int Depth = 999;
   gchild #(.D(Depth)) g (.a(a));
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
