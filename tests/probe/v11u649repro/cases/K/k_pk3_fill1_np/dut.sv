package cfg_pkg;
   parameter int Q = 3;
   typedef logic [1:0][3:0] w2_t;
   parameter logic [1:0][1:0][1:0] WIDTH_C = '1;
endpackage
module core import cfg_pkg::*; (output int o);
   assign o = int'(WIDTH_C);
endmodule
