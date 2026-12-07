module dut #(parameter int A = 3, parameter int B = 0) (output int o);
  localparam int N = ((A -> B) ? 4 : 8) + 1;
  assign o = N;
endmodule
