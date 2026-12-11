module core #(parameter int W = 8) (output logic [W-1:0] o);
  logic [W-1:0] RC [2];
  assign RC[1] = 8'h82;
  assign o = RC[1];
endmodule
module top(output logic [7:0] o);
  core u(.o);
endmodule
