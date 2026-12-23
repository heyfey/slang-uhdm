module top(output logic [3:0] o);
  let A = 1;
  assign o = 4'd0;
  initial $display("%d", A);
endmodule
