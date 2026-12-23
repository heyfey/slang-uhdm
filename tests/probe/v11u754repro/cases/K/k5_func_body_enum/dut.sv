package q;
  typedef enum logic [1:0] { Q_A, Q_B, Q_C } q_t;
endpackage
interface c_if import q::*; #(parameter q_t T = Q_B) ();
  function automatic q_t f();
    return Q_C;
  endfunction
endinterface
module top;
endmodule
