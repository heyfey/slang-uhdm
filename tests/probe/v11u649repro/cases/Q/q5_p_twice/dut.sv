package cfg_pkg;
   parameter int Q = 3;
   function automatic int f(int x); return x + 1; endfunction
   parameter logic [7:0] WIDTH_C = 8'd3 + 8'd4;
endpackage
module core (output int o);
   import cfg_pkg::*;
   logic [$bits(WIDTH_C)-1:0] b = '1;
   logic [$bits(WIDTH_C)-1:0] b2 = '1;
   assign o = int'(b) + int'(b2);
endmodule
