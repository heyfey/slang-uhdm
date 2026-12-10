package cfg_pkg;
   parameter int Q = 3;
   parameter logic [7:0] WIDTH_C = 8'(-3);
endpackage
module core (output int o);
   import cfg_pkg::*;
   assign o = 0;
endmodule
