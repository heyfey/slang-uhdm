module dut #(parameter int A = 3, parameter int B = 0) (output int o);
  localparam int P = A -> B;
  localparam int R = P + 1;
  assign o = R;
endmodule
