program pg #(parameter Q = 102) (output logic [63:0] qo);
  assign qo = Q;
endprogram
module top(output logic [63:0] qo);
  pg #(.Q("B")) u (.qo(qo));
endmodule
