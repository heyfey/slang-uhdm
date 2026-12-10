package cfg_pkg;
   typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
   typedef logic [1:0][3:0] w2_t;
   parameter s_t [1:0] WIDTH_C = '{'{a: 4'h1, b: 4'h2}, '{a: 4'h3, b: 4'h4}};
endpackage
module core import cfg_pkg::*; (output int o);
   assign o = int'(WIDTH_C);
endmodule
