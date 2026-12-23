module dut #(parameter [3:0] G = 9) (output logic [7:0] w);
  logic [7:0] t;
  assign t = {G, 4'd6};
  assign w = t;
endmodule
