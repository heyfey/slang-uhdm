module dut #(parameter int N = 3) (output logic [127:0] w);
  assign w = {4'd1, {N{1'b1}}};
endmodule
