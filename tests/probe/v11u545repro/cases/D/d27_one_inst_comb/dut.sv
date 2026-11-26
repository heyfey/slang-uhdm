module sub (output logic [7:0] o);
  localparam logic [7:0] D = 8'h67;
  logic [7:0] arr [2];
  always_comb arr = '{default: D};
  assign o = arr[0];
endmodule
module top (output logic [7:0] o);
  sub a (.o(o));
endmodule
