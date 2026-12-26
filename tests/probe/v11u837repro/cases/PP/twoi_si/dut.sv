module sink #(parameter Q = "A") (output logic [63:0] qo);
  assign qo = Q;
endmodule
module top(output logic [63:0] qo, output logic [63:0] q2);
  sink #(.Q(5)) u (.qo(qo));
  sink u2 (.qo(q2));
endmodule
