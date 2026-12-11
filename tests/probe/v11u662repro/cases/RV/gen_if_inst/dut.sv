interface I; logic q; modport mp(input q); endinterface
interface J; logic s; endinterface
module ch #(parameter int K = 1) (I i, input logic r, output logic o);
  assign o = r;
endmodule
module top (input logic r, output logic [3:0] o);
  I t();
  for (genvar k = 0; k < 3; k++) begin : g
    I ti();
    ch #(.K(2)) u (ti, r, o[k]);
  end
endmodule
