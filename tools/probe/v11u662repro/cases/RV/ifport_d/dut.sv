interface I; logic q; modport mp(input q); endinterface
interface H (I ip); logic h; endinterface
module ch #(parameter int K = 1) (H hh, input logic r, output logic o);
  assign o = r;
endmodule
module top (input logic r, output logic [3:0] o);
  I t();
  H th(t);
  ch #(.K(2)) u (th, r, o[0]);
endmodule
