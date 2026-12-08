module dut #(parameter [1:0] A = 1) (output [2:0] w);
  if (1) begin : g
    assign w = {A, 1'b0};
  end
endmodule
