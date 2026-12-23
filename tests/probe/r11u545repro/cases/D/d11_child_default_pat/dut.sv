module child (output logic [7:0] o);
  localparam logic [7:0] D = 8'h3C;
  logic [7:0] arr [2];
  always_comb arr = '{default: D};
  assign o = arr[1];
endmodule
module top (output logic [7:0] o);
  child u (.o(o));
endmodule
