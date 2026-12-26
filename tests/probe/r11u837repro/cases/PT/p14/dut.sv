module sink #(parameter Q = "A") (output logic [31:0] qo);
  assign qo = Q + 1;
endmodule
module top(output logic [31:0] qo);
  sink #(.Q(5)) u (.qo(qo));
endmodule
