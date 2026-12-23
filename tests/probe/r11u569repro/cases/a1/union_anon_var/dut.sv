module dut #(parameter int W = 8) (output logic [31:0] o);
  union packed { logic [W-1:0] a; logic [W-1:0] b; } x;
  assign o = x;
endmodule
