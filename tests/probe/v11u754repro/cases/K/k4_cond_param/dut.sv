package q;
  typedef enum logic [1:0] { Q_A, Q_B, Q_C } q_t;
endpackage
interface c_if import q::*; #(parameter q_t T = Q_B, parameter int W = (T == Q_C) ? 8 : 4) ();
  logic [W-1:0] s;
endinterface
module top;
endmodule
