typedef struct packed { logic [1:0] a; logic b; } s_t;
typedef enum logic [1:0] {E0, E1, E2} e_t;
interface ifp;
  s_t [1:0] v;
endinterface
module ch(ifp i, output logic [2:0] y);
  assign y = i.v[1];
endmodule
module top(output logic [2:0] y [5]);
  ifp u ();
  ifp w ();
  ifp a [3] ();
  ch c0 (.i(u), .y(y[0]));
  ch c1 (.i(w), .y(y[1]));
  for (genvar k = 0; k < 3; k++) begin : l
    ch c (.i(a[k]), .y(y[2 + k]));
  end
endmodule
