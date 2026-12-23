module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o);
   typedef struct packed { logic [15:0] lo; logic [15:0] hi; } info_t;
   parameter info_t Info = info_t'(32'h0010_0020);
   localparam int N = Info.hi;
   child #(.Depth(N)) u (.a(o));
endmodule
