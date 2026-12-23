module top(output logic o);
  assign o = (8'd1 === 8'd2) ^ 1'b1;
endmodule
