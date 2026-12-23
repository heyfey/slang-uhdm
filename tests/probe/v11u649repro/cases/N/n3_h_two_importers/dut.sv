package cfg_pkg;
   parameter int Q = 3;
   typedef enum logic [1:0] {EA, EB, EC} e_t;
   typedef logic [7:0] w_t;
   typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
   function automatic int f(int x); return x + 1; endfunction
   parameter logic [7:0] WIDTH_C = 8'({4'h1, 4'h2});
endpackage
module leaf1 (output int o);
   import cfg_pkg::*;
   assign o = 0;
endmodule
module leaf2 (output int o);
   import cfg_pkg::*;
   assign o = 0;
endmodule
module core (output int o, output int o2);
   leaf1 a(.o(o));
   leaf2 b(.o(o2));
endmodule
