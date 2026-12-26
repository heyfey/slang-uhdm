module sink #(parameter Q = 102) (output logic [63:0] qo);
  assign qo = Q;
endmodule
module top #(parameter E = 1) (output logic [63:0] qo);
  if (E) begin : g
    sink #(.Q("B")) u (.qo(qo));
  end
endmodule
