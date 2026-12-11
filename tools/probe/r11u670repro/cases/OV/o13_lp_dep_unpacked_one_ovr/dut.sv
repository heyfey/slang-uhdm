module core #(parameter int W = 8) (output logic [W-1:0] o);
  localparam logic [W-1:0] RC [1] = '{8'h82};
  assign o = RC[0];
endmodule
module top(output logic [7:0] o);
  core #(.W(8)) u(.o);
endmodule
