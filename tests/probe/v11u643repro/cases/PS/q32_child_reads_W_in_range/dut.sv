package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [W:0] y);
  assign y = '0;
endmodule
module dut #(parameter int unsigned W = 7) (output logic [9:0] y);
  mid u_mid (.y(y));
endmodule
