module sink #(parameter Q = 102) (output logic [63:0] qo);
  assign qo = 0;
endmodule
module top(output logic [63:0] qo);
  sink #(.Q("B")) u (.qo(qo));
endmodule
