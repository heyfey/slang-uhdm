module top(output logic o);
  localparam bit [1:(-1)] P = 3'b101;
  assign o = P[0];
endmodule
