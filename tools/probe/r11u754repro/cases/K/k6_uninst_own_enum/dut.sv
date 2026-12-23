interface ic #(
  parameter int W = 1
);
  typedef enum {
    Q_A,
    Q_B
  } q_t;
  localparam q_t L = Q_B;
endinterface
module top;
endmodule
