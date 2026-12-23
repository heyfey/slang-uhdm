interface class iu #(type U = int);
  pure virtual function U get();
endclass
package pk;
  interface class ip #(type V = byte, parameter int N = 2);
    pure virtual function V getp();
  endclass
endpackage
module leaf #(parameter type T = logic, parameter int W = 3) (output logic [W-1:0] o);
  interface class ic #(type K = shortint, type J = K, parameter int Q = 4);
    pure virtual function K getk();
  endclass
  class impl implements ic #(byte);
    virtual function byte getk();
      return 8'd1;
    endfunction
  endclass
  assign o = '0;
endmodule
module top (output logic [2:0] o, output logic [4:0] p);
  leaf u0 (.o(o));
  leaf #(.T(bit), .W(5)) u1 (.o(p));
endmodule
