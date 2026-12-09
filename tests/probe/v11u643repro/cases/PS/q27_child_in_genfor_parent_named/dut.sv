package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut #(parameter int unsigned W = 7) (output logic [31:0] y [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    mid u_mid (.y(y[i]));
  end
endmodule
