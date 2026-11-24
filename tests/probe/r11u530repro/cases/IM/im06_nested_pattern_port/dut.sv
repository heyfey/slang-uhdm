// r11u530 grid IM: AssignmentPatternInAssignmentPattern's shape: a nested pattern parameter as a port actual
package pkg;
  typedef enum logic [3:0] { T = 4'h6, F = 4'h9 } m_t;
  typedef struct packed { m_t en; } in_t;
  typedef struct packed { logic [1:0] ph; in_t cfg; } out_t;
  parameter out_t H = '{ ph: 2'd0, cfg: '{ en: T } };
endpackage
module foo import pkg::*; (input out_t D);
endmodule
module top();
  import pkg::*;
  foo f(.D(H));
endmodule
