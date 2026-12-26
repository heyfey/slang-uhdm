module sink #(parameter Q = "A") (output logic [63:0] qo);
  assign qo = 0;
endmodule
module top(output logic [63:0] qo);
  sink #(.Q(5)) u (.qo(qo));
endmodule
