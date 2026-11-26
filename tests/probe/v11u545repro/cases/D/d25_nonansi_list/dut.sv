module top #(parameter W = 8, parameter logic [7:0] D = 8'h13) (output logic [7:0] o);
  logic [7:0] arr [2];
  always_comb arr = '{default: D};
  assign o = arr[1];
endmodule
