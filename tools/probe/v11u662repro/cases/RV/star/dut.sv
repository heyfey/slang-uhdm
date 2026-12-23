interface I; logic q; modport mp(input q); endinterface
interface J; logic s; endinterface
module ch #(parameter int K = 1) (I i, input logic r, output logic o);
  assign o = r;
endmodule
module top (input logic r, output logic [3:0] o);
  I i();
  logic [3:0] oo;
  wire r2;
  ch #(.K(2)) u (.*, .o(o[0]));
endmodule
