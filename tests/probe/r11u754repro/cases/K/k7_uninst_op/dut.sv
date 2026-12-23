package q;
  typedef enum {
    Q_A,
    Q_B
  } q_t;
endpackage
interface ic
  import q::*;
#(
  parameter int N = Q_B + 1
);
endinterface
module top;
endmodule
