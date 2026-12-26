module sink #(parameter Q = 102) (output logic [63:0] qo);
  assign qo = Q;
endmodule
module top #(parameter P = "B") (output logic [63:0] qo);
  sink #(.Q(P)) u (.qo(qo));
endmodule
