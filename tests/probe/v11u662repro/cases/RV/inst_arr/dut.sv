interface I; logic q; modport mp(input q); endinterface
interface J; logic s; endinterface
module ch #(parameter int K = 1) (I i, input logic r, output logic o);
  assign o = r;
endmodule
module top (input logic r, output logic [3:0] o);
  I t();
  ch #(.K(2)) u[1:0] (t, r, o[1:0]);
endmodule
