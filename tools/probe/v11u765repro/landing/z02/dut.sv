package pk;
   typedef struct packed { logic [7:0] n; } cfg_t;
endpackage
module leaf #(parameter int Depth = 4) (output int a);
   localparam int Aw = $clog2(Depth);
   localparam int Cn = $countones(Depth);
   assign a = Aw + Cn;
endmodule
module top(output int o, output int p);
   import pk::*;
   parameter cfg_t Cfg = cfg_t'(8'd20);
   localparam int N = Cfg.n;
   leaf #(.Depth(N)) u (.a(o));
   if (1) begin : g
      localparam int M = Cfg.n;
      leaf #(.Depth(M)) v (.a(p));
   end
endmodule
