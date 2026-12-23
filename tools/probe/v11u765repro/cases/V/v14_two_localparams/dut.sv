module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam A = Info.x;
   localparam B = A;
   child #(.Depth(B)) u (.a(o));
endmodule
