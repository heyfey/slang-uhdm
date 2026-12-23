package q;
  typedef enum logic [1:0] { Q_A, Q_B, Q_C } q_t;
endpackage
interface c_if import q::*; #(parameter q_t T = Q_B) ();
  logic [1:0] s;
endinterface
module top #(parameter bit EN = 0);
  if (EN) begin : g
    c_if u();
  end
endmodule
