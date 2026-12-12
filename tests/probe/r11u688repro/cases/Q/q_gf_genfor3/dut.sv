package pkg;
  typedef struct packed { logic [3:0] en; } cfg_t;
  typedef struct packed { logic [1:0] phase; cfg_t cfg; } attr_t;
  parameter attr_t A = '{ phase: 2'd1, cfg: '{ en: 4'h6 } };
endpackage
module top import pkg::*; (input attr_t a, output attr_t y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign y[i] = A;
  end
endmodule
