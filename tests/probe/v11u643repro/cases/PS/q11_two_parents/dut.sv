package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module mid2 (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
module dut #(parameter int unsigned W = 7) (output logic [31:0] y, output logic [31:0] y2);
  mid u_a (.y(y));
  mid2 u_b (.y(y2));
endmodule
