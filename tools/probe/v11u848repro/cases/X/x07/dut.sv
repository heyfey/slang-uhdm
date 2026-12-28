// v848 grid X: a value no 64-bit signed integer holds, where the exporter reads numbers from text
module top(output logic [7:0] o);
  localparam logic [64:0] Q = 65'h1_FFFF_FFFF_FFFF_FFFF;
  logic [7:0] m [Q[1:0]:0];
  assign o = m[0];
endmodule
