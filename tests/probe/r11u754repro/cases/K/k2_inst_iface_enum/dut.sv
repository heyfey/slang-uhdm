package q;
  typedef enum {
    Q_A,
    Q_B
  } q_t;
endpackage
interface ic
  import q::*;
#(
  parameter q_t T = Q_B
);
endinterface
module top;
  ic u();
endmodule
