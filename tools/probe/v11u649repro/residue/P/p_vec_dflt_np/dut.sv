package cfg_pkg;
   typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
   typedef logic [1:0][3:0] w2_t;
   parameter logic [7:0] WIDTH_C = '{default: 1'b1};
endpackage
module core import cfg_pkg::*; (output int o);
   assign o = int'(WIDTH_C);
endmodule
