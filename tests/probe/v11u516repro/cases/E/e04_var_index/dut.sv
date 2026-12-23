module dut(input logic [1:0] i, output logic [7:0] y);
  localparam logic [3:0][7:0] T = {8'h1, 8'h2, 8'h3, 8'h4};
  assign y = T[i];
endmodule
