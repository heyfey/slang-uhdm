package cfg_pkg;
   parameter int Q = 3;
   function automatic int f(int x); return x + 1; endfunction
   parameter logic [7:0] WIDTH_C = 8'd3 + 8'd4;
endpackage
import cfg_pkg::*;
module core (output int o);
   logic [$bits(WIDTH_C)-1:0] b = '1;
   assign o = int'(b);
endmodule
