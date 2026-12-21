module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o, output int p);
   typedef struct packed { logic [7:0] n; } cfg_t;
   parameter cfg_t Cfg = cfg_t'(8'd20);
   localparam int N = Cfg.n;
   child #(.Depth(N)) u (.a(o));
   if (1) begin : g
      localparam int M = Cfg.n;
      child #(.Depth(M)) v (.a(p));
   end
endmodule
