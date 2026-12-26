interface ifc #(parameter Q = "A") (output logic [63:0] qo);
  assign qo = Q;
endinterface
module top(output logic [63:0] qo);
  ifc #(.Q(5)) u (.qo(qo));
endmodule
