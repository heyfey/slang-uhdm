module child(output int a);
   parameter  int Depth = 999;
   localparam string Aw = $typename(Depth);
   assign a = Aw.len();
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
