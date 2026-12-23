module dut #(parameter int G = 5, parameter int H = 9) (output logic [15:0] w);
  assign w = {G > H, G == 5, 2'b10};
endmodule
