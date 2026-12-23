module sub (output logic [7:0] o);
  parameter logic [7:0] D = 8'h44;
  logic [7:0] arr [2];
  always_comb arr = '{default: D};
  assign o = arr[1];
endmodule
module top (output logic [7:0] o, output logic [7:0] p);
  sub #(.D(8'h99)) a (.o(o));
  sub b (.o(p));
endmodule
