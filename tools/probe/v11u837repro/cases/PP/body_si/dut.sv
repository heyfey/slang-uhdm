module sink (output logic [63:0] qo);
  parameter Q = "A";
  assign qo = Q;
endmodule
module top(output logic [63:0] qo);
  sink #(.Q(5)) u (.qo(qo));
endmodule
