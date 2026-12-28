// v848 grid X: a value no 64-bit signed integer holds, where the exporter reads numbers from text
module sub #(parameter logic [127:0] P = 0) (output logic [127:0] o);
  assign o = P;
endmodule
module top(output logic [127:0] o);
  sub #(.P(128'hFFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF)) u (.o(o));
endmodule
