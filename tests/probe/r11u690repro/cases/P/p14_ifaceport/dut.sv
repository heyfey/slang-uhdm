interface T ();
  logic z;
endinterface
interface I #(parameter int W = 4) (T t);
  logic [W-1:0] d;
endinterface
module s (I x, output logic [3:0] o);
  assign o = x.d[3:0];
endmodule
module top (output logic [3:0] o);
  T t();
  I #(8) u(t);
  s a(.x(u), .o(o));
endmodule
