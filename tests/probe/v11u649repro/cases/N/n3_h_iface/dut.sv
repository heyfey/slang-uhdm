package cfg_pkg;
   parameter int Q = 3;
   typedef enum logic [1:0] {EA, EB, EC} e_t;
   typedef logic [7:0] w_t;
   typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
   function automatic int f(int x); return x + 1; endfunction
   parameter logic [7:0] WIDTH_C = 8'({4'h1, 4'h2});
endpackage
interface core_if;
   import cfg_pkg::*;
   logic [7:0] s;
endinterface
module core (output int o);
   core_if u_if();
   assign o = 0;
endmodule
