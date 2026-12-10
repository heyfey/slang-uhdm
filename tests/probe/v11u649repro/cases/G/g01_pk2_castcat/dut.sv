package cfg_pkg;
   parameter int Q = 3;
   parameter logic [1:0][3:0] WIDTH_C = 8'({4'h1, 4'h2});
endpackage
module core (output int o);
   import cfg_pkg::*;
   assign o = 0;
endmodule
