module top(output logic o);
  localparam bit [4'd1:0] P = 2'b01;
  assign o = P[0];
endmodule
