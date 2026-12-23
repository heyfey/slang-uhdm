typedef enum logic [1:0] { E0, E1 } e_t;
typedef struct packed { logic a; e_t e; } ds_t;
interface chan #(parameter type DT = int) ();
  DT u [2];
endinterface
module sink (chan ch, output logic o);
  always_comb o = ^ch.u[0];
endmodule
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  chan #(.DT(pay_t)) c0 ();
  sink s (.ch(c0), .o(o));
endmodule
