module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
typedef struct packed { int x; } info_t;
module mid(output int o);
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
module top(output int o);
   mid #(.Info('{x: 12})) m (.o(o));
endmodule
