module top(output logic y);
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x;
  assign y = x matches tagged b 8'h5a ? 1'b1 : 1'b0;
endmodule
