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
module child #(parameter type T = logic) (input T a, output T o);
  T r; assign r = a; assign o = r;
endmodule
module mid(input pk::s_t a, output pk::s_t o); child #(.T(pk::s_t)) u(.a(a), .o(o)); endmodule
module top(input pk::s_t a, output pk::s_t o, output pk::s_t p);
  mid m1(.a(a), .o(o)); mid m2(.a(a), .o(p));
endmodule
