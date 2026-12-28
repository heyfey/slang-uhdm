// v848 grid X: a value no 64-bit signed integer holds, where the exporter reads numbers from text
module top(output logic [7:0] o);
  localparam logic [63:0] P = 64'hFFFF_FFFF_FFFF_FFFF;
  assign o = P[7:0];
endmodule
