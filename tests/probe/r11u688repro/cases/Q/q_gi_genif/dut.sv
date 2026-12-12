package pkg;
  typedef struct packed { logic [3:0] en; } cfg_t;
  typedef struct packed { logic [1:0] phase; cfg_t cfg; } attr_t;
  parameter attr_t A = '{ phase: 2'd1, cfg: '{ en: 4'h6 } };
endpackage
module top import pkg::*; #(parameter bit E = 1) (input attr_t a, output attr_t y);
  if (E) begin : g
    assign y = A;
  end else begin : h
    assign y = a;
  end
endmodule
