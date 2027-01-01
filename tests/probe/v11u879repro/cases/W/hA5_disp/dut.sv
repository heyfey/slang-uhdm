module top(output logic o);
  parameter P = 8'hA5;
  localparam [63:0] RD = P;
  initial $display(RD);
endmodule
