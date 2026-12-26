module sink #(parameter Q) (output logic [31:0] qo);
  assign qo = Q;
endmodule
module top(output logic [31:0] qo);
  sink #(.Q("B")) u (.qo(qo));
endmodule
