interface T #(parameter int W = 8);
  typedef logic [W-1:0] v_t;
  typedef struct packed { v_t a; logic b; } s_t;
endinterface
interface I (T t);
  logic [7:0] d;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  T tt ();
  I u (tt);
  c c0 (.i(u), .y(y));
endmodule
