module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   function automatic int f(int v); return v + 7; endfunction
   parameter info_t Info = info_t'(f(3));
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
