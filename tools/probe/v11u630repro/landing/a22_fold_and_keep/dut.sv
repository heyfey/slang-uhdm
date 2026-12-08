module dut #(parameter [3:0] G = 9) (input logic [3:0] s, output logic [7:0] w, output logic [7:0] v);
  assign w = {G, 4'd6};
  assign v = {G, s};
endmodule
