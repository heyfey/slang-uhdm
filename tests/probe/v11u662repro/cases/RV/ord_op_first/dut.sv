interface I; logic q; modport mp(input q); endinterface
interface J; logic s; endinterface
module ch #(parameter int K = 1) (input logic r, I i, output logic o);
  assign o = r;
endmodule
module top (input logic r, output logic [3:0] o);
  I t();
  ch u (~r, t, o[0]);
endmodule
