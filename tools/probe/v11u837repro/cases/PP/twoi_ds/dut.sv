module sink #(parameter Q = 102) (output logic [63:0] qo);
  assign qo = Q;
endmodule
module top(output logic [63:0] qo, output logic [63:0] q2);
  sink #(.Q("B")) u (.qo(qo));
  sink u2 (.qo(q2));
endmodule
