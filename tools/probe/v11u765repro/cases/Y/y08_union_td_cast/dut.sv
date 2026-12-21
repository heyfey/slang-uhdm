module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   typedef union packed { int a; int b; } u_t;
   parameter info_t Info = u_t'(10);
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
