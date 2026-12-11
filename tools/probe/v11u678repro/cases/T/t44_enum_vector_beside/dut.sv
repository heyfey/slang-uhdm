module top(input logic [3:0] i, output logic [3:0] o, output logic [3:0] o2);
  typedef struct packed { logic a; logic [2:0] b; } s_t;
  typedef s_t a_t;
  typedef logic [3:0] v_t;
  typedef v_t va_t;
  typedef enum logic [1:0] {X, Y} e_t;
  typedef e_t ea_t;
  a_t n;
  va_t w;
  ea_t e;
  assign n = i;
  assign w = i;
  assign e = ea_t'(i[1:0]);
  assign o = n;
  assign o2 = w ^ {2'b0, e};
endmodule
