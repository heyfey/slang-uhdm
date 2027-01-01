module top(output logic o);
  parameter P = 'h1f;
  localparam RD = P;
  initial $display(RD);
endmodule
