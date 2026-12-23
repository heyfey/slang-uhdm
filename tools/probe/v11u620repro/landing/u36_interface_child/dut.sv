package pk;
  localparam int unsigned W = 8;
  typedef logic [7:0] w_t;
  typedef w_t a_t;
  typedef logic [W-1:0] pw_t;
  typedef logic [1:0][3:0] m_t;
  typedef int i_t;
  typedef struct packed { logic [3:0] a; logic b; } s_t;
  typedef struct packed { logic [3:0] a; bit b; } sb_t;
  typedef enum logic [1:0] { E0, E1 } e_t;
  typedef struct packed { e_t e; logic b; } se_t;
  typedef union packed { logic [4:0] x; logic [4:0] y; } u_t;
  typedef struct { logic [3:0] a; logic b; } us_t;
endpackage
interface ifc #(parameter type T = logic) ();
  T d; logic v;
  modport m(input d, output v);
endinterface
module top(input pk::s_t a, output logic o);
  ifc #(.T(pk::s_t)) i();
  assign i.d = a; assign o = i.v;
endmodule
