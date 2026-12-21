module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   localparam int Cn = $countones(Depth);
   assign a = Aw + Cn;
endmodule
module top(output int o[2]);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   for (genvar i = 0; i < 2; i++) begin : g
     child #(.Depth(N)) u (.a(o[i]));
   end
endmodule
