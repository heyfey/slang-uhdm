module top(output logic o);
  localparam bit ['h1:0] P = 2'b01;
  assign o = P[0];
endmodule
