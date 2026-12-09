module top(output logic [3:0] o);
  localparam int P = 3;
  let B = P + 1;
  assign o = 4'd0;
endmodule
