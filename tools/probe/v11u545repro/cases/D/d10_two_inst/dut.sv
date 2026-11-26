module sub (output logic [7:0] o);
  localparam logic [7:0] D = 8'h66;
  logic [7:0] arr [2];
  assign arr = '{default: D};
  assign o = arr[0];
endmodule
module top (output logic [7:0] o, output logic [7:0] p);
  sub a (.o(o));
  sub b (.o(p));
endmodule
