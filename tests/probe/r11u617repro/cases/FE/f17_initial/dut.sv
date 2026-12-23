module dut #(parameter int N = 3) (output logic [N-1:0] q);
  logic [N-1:0] x;
  initial foreach (x[i]) x[i] = 1'b0;
  assign q = x;
endmodule
