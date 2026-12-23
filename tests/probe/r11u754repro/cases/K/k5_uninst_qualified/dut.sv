package q;
  typedef enum {
    Q_A,
    Q_B
  } q_t;
endpackage
interface ic #(
  parameter q::q_t T = q::Q_B
);
endinterface
module top;
endmodule
