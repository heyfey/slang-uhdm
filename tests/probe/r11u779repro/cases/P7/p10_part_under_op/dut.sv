module dut #(parameter logic [7:0] P = 8'h3C, parameter logic [7:0] Q = 8'hA5) (input logic [7:0] n, m, output logic [3:0] o);
  assign o = (P[3:0] + 4'd1) & Q[3];
endmodule
