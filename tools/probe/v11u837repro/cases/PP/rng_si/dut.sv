module sink #(parameter [15:0] Q = "AB") (output logic [63:0] qo);
  assign qo = Q;
endmodule
module top(output logic [63:0] qo);
  sink #(.Q(5)) u (.qo(qo));
endmodule
