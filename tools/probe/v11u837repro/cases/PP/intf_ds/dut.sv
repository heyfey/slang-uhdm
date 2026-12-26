interface ifc #(parameter Q = 102) (output logic [63:0] qo);
  assign qo = Q;
endinterface
module top(output logic [63:0] qo);
  ifc #(.Q("B")) u (.qo(qo));
endmodule
