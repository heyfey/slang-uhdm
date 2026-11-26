module top #(type T = logic [7:0]) (output logic [7:0] o);
  localparam logic [7:0] D = 8'h22;
  T arr [2];
  always_comb arr = '{default: D};
  assign o = arr[1];
endmodule
