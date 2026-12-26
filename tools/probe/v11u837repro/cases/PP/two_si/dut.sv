module sink #(parameter Q = "A") (output logic [63:0] qo);
  assign qo = Q;
endmodule
module mid #(parameter M = "A") (output logic [63:0] qo);
  sink #(.Q(M)) u (.qo(qo));
endmodule
module top(output logic [63:0] qo);
  mid #(.M(5)) m (.qo(qo));
endmodule
