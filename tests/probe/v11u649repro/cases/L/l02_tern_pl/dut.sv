package cfg_pkg;
   parameter int Q = 3;
   parameter logic [7:0] WIDTH_C = (Q > 2) ? 8'd1 : 8'd2;
endpackage
module core #(parameter int X = 1) (output int o);
   import cfg_pkg::*;
   assign o = 0;
endmodule
