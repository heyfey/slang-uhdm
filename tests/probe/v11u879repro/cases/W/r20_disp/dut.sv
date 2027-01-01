module top(output logic o);
  parameter real P = 2.0;
  localparam real RD = P;
  initial $display(RD);
endmodule
