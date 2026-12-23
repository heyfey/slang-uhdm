module dut #(parameter type T = logic [7:0], parameter T X [2] = '{8'h1, 8'h2}) (output [7:0] o);
  assign o = X[0];
endmodule
