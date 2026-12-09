package p;
  localparam int unsigned W = 10;
  localparam int unsigned X = 20;
endpackage
module mid import p::*; #(parameter int unsigned W = 9, parameter int unsigned X = 19) (output logic [31:0] y);
  assign y = W + X;
endmodule
module dut #(parameter int unsigned W = 7) (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
