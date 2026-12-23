package p;
  localparam dev_w = 20;
  localparam [dev_w-1:0] UCODE = 20'h0_8???;
endpackage
module top import p::*; (input logic [19:0] a, output logic y);
  assign y = a inside {UCODE};
endmodule
