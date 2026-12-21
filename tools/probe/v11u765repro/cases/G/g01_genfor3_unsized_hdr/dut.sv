module child #(parameter int Depth = 999) (output int a);
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o[3]);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'('hA);
   localparam int N = Info.x;
   for (genvar i = 0; i < 3; i++) begin : g
     child #(.Depth(N)) u (.a(o[i]));
   end
endmodule
