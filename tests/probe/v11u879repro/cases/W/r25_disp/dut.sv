module top(output logic o);
  parameter real P = 2.5;
  localparam real RD = P;
  initial $display(RD);
endmodule
