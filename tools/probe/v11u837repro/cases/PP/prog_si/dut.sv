program pg #(parameter Q = "A") (output logic [63:0] qo);
  assign qo = Q;
endprogram
module top(output logic [63:0] qo);
  pg #(.Q(5)) u (.qo(qo));
endmodule
