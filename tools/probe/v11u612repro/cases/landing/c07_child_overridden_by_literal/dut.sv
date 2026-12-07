module leaf #(parameter bit EN = 1, parameter int W = 8) (output logic o);
  localparam bit OK = (W > 4) -> EN;
  assign o = OK;
endmodule
module dut (output logic o);
  leaf #(.EN(0), .W(16)) u (.o(o));
endmodule
