`define PD(n) input logic [3:0] n``_i
module top(`PD(abc), output logic [3:0] y);
  assign y = abc_i;
endmodule
