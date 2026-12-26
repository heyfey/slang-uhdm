module sink #(parameter R = 7, parameter Q = R) (output logic [63:0] qo);
  assign qo = Q;
endmodule
module top(output logic [63:0] qo);
  sink #(.Q("B")) u (.qo(qo));
endmodule
