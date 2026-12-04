module dut #(parameter logic [3:0] P = 4'b0101)(input logic [7:0] v, output logic [1:0] y);
  assign y = v[P[2]+1:P[0]];
endmodule
