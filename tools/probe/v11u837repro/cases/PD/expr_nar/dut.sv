module sink #(parameter Q = 2+3) (output logic [63:0] qo);
  assign qo = Q;
endmodule
module top(output logic [63:0] qo);
  sink #(.Q(1'b1)) u (.qo(qo));
endmodule
