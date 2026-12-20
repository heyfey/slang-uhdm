package q;
  typedef enum logic [1:0] { Q_A, Q_B, Q_C } q_t;
endpackage
interface c_if import q::*; #(parameter q_t T = Q_B) ();
  if (T == Q_B) begin : g
    localparam q_t L = Q_C;
    logic [1:0] s;
  end
endinterface
module top;
endmodule
