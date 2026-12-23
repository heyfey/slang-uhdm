package q;
  typedef enum {
    Q_A,
    Q_B
  } q_t;
endpackage
module mc
  import q::*;
#(
  parameter q_t T = Q_B
);
endmodule
module top;
endmodule
