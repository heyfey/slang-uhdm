package pk;
  localparam int K = 1;
  localparam bit [1:0-K] P = 3'b101;
endpackage
module top(output logic o);
  assign o = pk::P[0];
endmodule
