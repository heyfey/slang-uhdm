package cfg_pkg;
   parameter int Q = 3;
   function automatic int f(int x); return x + 1; endfunction
   parameter logic [7:0] WIDTH_C = 8'd3 + 8'd4;
endpackage
interface core_if;
   import cfg_pkg::*;
   logic [$bits(WIDTH_C)-1:0] b;
endinterface
module core (output int o);
   core_if u();
   assign o = 0;
endmodule
