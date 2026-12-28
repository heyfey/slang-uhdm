// v848 grid X: a value no 64-bit signed integer holds, where the exporter reads numbers from text
module top(output logic [127:0] o);
  parameter logic [127:0] P = 128'hFFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF;
  assign o = P;
endmodule
