module child(output int a, output int b);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   localparam int Bw = $clog2(Depth);
   assign a = Aw;
   assign b = Bw;
endmodule
module top(output int o, output int p);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o), .b(p));
endmodule
