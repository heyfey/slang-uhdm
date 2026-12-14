module dut #(parameter type T = logic [7:0], parameter int X = 8'h5) (output [7:0] o);
  assign o = X;
endmodule
