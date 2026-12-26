module sink #(parameter Q = -3) (output logic [63:0] qo);
  assign qo = Q;
endmodule
module top(output logic [63:0] qo);
  sink #(.Q("LONGSTRING")) u (.qo(qo));
endmodule
