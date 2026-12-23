typedef enum logic [1:0] {R0, R1} r_t;
typedef struct packed { r_t [2:0] regTag; logic [3:0] d; } s_t;
typedef struct packed { int n; logic b; } t_t;
typedef union packed { logic [3:0] x; logic [3:0] y; } u_t;
typedef struct packed { u_t un; logic c; } w_t;
interface ifm;
  s_t ma [2];
endinterface
module ch(ifm i, output logic [3:0] y);
  assign y = i.ma[1].d;
endmodule
module mid(output logic [3:0] y [3], output logic [3:0] z);
  ifm a [3] ();
  for (genvar k = 0; k < 3; k++) begin : l
    ch c (.i(a[k]), .y(y[k]));
  end
  if (1) begin : g
    ifm w ();
    ch c (.i(w), .y(z));
  end
endmodule
module top(output logic [3:0] y [3], output logic [3:0] z, output logic [3:0] y2 [3], output logic [3:0] z2);
  mid m0 (.y(y), .z(z));
  mid m1 (.y(y2), .z(z2));
endmodule
