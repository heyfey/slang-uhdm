package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module mid3 #(parameter int unsigned W = 7) (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
module dut (output logic [31:0] y);
  mid3 #(.W(5)) u (.y(y));
endmodule
