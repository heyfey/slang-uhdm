module top(output logic o);
  localparam bit P [1:-1] = '{1,0,1};
  assign o = P[0];
endmodule
