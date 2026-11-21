module top(output logic o);
  assign o = (^8'd7) ^ 1'b1;
endmodule
