module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   if (Depth > 4) begin : g
     assign a = Aw;
   end else begin : h
     assign a = 0;
   end
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
