module top(output logic [23:0] w);
  localparam bit [2:0][7:0] L = 24'h030201;
  assign w = L ^ 24'd0;
endmodule
