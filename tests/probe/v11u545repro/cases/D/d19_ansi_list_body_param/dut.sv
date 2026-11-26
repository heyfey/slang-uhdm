module top #(parameter int W = 8) (output logic [7:0] o);
  parameter logic [7:0] D = 8'h51;
  logic [7:0] arr [2];
  always_comb arr = '{default: D};
  assign o = arr[1];
endmodule
