typedef union packed { logic [4:0] a; logic [4:0] b; } un_u;
module dut #(parameter type PT = un_u) (output logic y);
  PT [1:0] bus;
  assign bus = '0;
  assign y = bus[1][0];
endmodule
