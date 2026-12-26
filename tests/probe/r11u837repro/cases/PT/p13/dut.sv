module sink #(parameter Q = ("A")) (output logic [31:0] qo);
  assign qo = Q;
endmodule
module top(output logic [31:0] qo);
  sink #(.Q(5)) u (.qo(qo));
endmodule
