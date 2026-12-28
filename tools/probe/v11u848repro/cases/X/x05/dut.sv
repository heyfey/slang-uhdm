// v848 grid X: a value no 64-bit signed integer holds, where the exporter reads numbers from text
module top(output logic [3:0] o);
  localparam int W = 2147483647;
  logic [W-2147483644:0] x;
  assign o = x;
endmodule
