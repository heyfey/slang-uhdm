package p;
  localparam int unsigned W = 10;
endpackage
module leaf import p::*; #(parameter int unsigned W = 5) (output logic [31:0] y);
  assign y = W;
endmodule
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  leaf u_leaf (.y(y));
endmodule
module dut #(parameter int unsigned W = 7) (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
