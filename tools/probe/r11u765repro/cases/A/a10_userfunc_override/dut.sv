module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   function automatic int f(int v); return v + 1; endfunction
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   child #(.Depth(f(N))) u (.a(o));
endmodule
