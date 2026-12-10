module top #(parameter int N = 3) (output logic [5:0] o);
  enum logic [1:0] {QM0, QM1} [N-1:0] qv;
  assign qv = '0;
  assign o = qv;
endmodule
