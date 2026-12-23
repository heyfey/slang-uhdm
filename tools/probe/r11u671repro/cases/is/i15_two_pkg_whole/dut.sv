package p;
  localparam [1:0][7:0] P = 16'h1234;
endpackage
module dut import p::*; (output logic [15:0] o);
  assign o = P;
endmodule
