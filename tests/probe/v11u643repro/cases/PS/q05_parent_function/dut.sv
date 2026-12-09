package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut (output logic [31:0] y);
  function automatic int W();
    return 7;
  endfunction
  mid u_mid (.y(y));
endmodule
