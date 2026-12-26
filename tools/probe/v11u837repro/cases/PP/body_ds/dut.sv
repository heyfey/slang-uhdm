module sink (output logic [63:0] qo);
  parameter Q = 102;
  assign qo = Q;
endmodule
module top(output logic [63:0] qo);
  sink #(.Q("B")) u (.qo(qo));
endmodule
