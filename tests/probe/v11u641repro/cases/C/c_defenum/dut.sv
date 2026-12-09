typedef enum logic [1:0] { E0, E1 } e_t;
interface chan #(parameter type DT = e_t) ();
  DT data;
endinterface
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  chan #(.DT(pay_t)) c0 ();
  assign o = ^c0.data;
endmodule
