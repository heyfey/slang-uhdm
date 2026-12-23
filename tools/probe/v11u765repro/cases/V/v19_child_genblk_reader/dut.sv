module child(output int a);
   parameter  int Depth = 999;
   if (1) begin : g
     localparam int Aw = $clog2(Depth);
     assign a = Aw;
   end
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
