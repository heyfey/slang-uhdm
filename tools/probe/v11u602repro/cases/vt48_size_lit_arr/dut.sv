module top(output logic o);
  localparam bit [$size(logic [1:0]):0] P = 3'b101;
  assign o = P[0];
endmodule
