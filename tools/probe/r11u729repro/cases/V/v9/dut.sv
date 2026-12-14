module core #(parameter int W = 8) (output logic [7:0] o);
  localparam logic [7:0] RC [W] = '{default: 8'h82};
  assign o = RC[1];
endmodule
module top(output logic [7:0] o);
  core #(.W(8)) u(.o);
endmodule
