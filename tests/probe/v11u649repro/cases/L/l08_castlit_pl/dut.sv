package cfg_pkg;
   parameter int Q = 3;
   parameter logic [7:0] WIDTH_C = 8'(5);
endpackage
module core #(parameter int X = 1) (output int o);
   import cfg_pkg::*;
   assign o = 0;
endmodule
