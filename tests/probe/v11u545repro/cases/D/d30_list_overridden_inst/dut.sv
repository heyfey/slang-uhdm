module sub #(parameter logic [7:0] D = 8'h69) (output logic [7:0] o);
  logic [7:0] arr [2];
  always_comb arr = '{default: D};
  assign o = arr[0];
endmodule
module top (output logic [7:0] o);
  sub #(.D(8'h70)) a (.o(o));
endmodule
