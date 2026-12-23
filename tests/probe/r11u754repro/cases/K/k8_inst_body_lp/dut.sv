package q;
  typedef enum {
    Q_A,
    Q_B
  } q_t;
endpackage
interface ic
  import q::*;
#(
  parameter int W = 1
);
  localparam q_t L = Q_B;
endinterface
module top;
  ic u();
endmodule
