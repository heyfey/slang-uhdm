module dut #(parameter int P = 5) (input logic c, output logic [3:0][7:0] w);
  assign w = c ? '{8'd1, 8'd2, 8'd3, 8'd4} : '{P, 6, 7, 8};
endmodule
