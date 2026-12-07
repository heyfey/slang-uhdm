typedef logic [5:0] q_t;
interface ifc #(parameter type T = q_t) ();
  T s;
endinterface
module top;
  ifc i();
endmodule
