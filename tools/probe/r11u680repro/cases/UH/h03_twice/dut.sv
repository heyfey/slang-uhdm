module core #(parameter int W = 8) (output logic [7:0] o);
  localparam logic [W-1:0] RC [2] = '{8'h01, 8'h82};
  assign o = RC[1];
endmodule
module top(output logic [7:0] o, output logic [7:0] p);
  core #(.W(8)) u(.o);
  core #(.W(16)) v(.o(p));
endmodule
