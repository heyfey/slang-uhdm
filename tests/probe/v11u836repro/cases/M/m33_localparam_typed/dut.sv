`define LP localparam logic [3:0] L = 4'd5;
module top(output logic [3:0] y);
  `LP
  assign y = L;
endmodule
