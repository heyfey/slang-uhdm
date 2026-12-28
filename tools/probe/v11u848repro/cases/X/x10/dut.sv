// v848 grid X: a value no 64-bit signed integer holds, where the exporter reads numbers from text
module top(output int o);
  localparam int unsigned N = 32'hFFFF_FFFF;
  assign o = int'(N);
endmodule
