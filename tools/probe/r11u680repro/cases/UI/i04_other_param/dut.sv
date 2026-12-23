module core #(parameter int W = 8) (output logic [7:0] o);
  localparam logic [W-1:0] A [2] = '{8'h01, 8'h82};
  localparam logic [W-1:0] RC [2] = A;
  assign o = RC[1];
endmodule
module top(output logic [7:0] o);
  core u(.o);
endmodule
