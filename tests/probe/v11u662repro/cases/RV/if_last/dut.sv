interface I; logic q; modport mp(input q); endinterface
interface J; logic s; endinterface
module ch #(parameter int K = 1) (input logic r, output logic o, I i);
  assign o = r;
endmodule
module top (input logic r, output logic [3:0] o);
  I t();
  ch #(.K(2)) u (r, o[0], t);
endmodule
