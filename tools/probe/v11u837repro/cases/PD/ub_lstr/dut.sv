module sink #(parameter Q = 'h1F) (output logic [63:0] qo);
  assign qo = Q;
endmodule
module top(output logic [63:0] qo);
  sink #(.Q("LONGSTRING")) u (.qo(qo));
endmodule
