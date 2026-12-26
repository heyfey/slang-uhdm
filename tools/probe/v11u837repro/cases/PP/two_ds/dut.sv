module sink #(parameter Q = 102) (output logic [63:0] qo);
  assign qo = Q;
endmodule
module mid #(parameter M = 102) (output logic [63:0] qo);
  sink #(.Q(M)) u (.qo(qo));
endmodule
module top(output logic [63:0] qo);
  mid #(.M("B")) m (.qo(qo));
endmodule
