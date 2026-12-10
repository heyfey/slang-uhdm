package p;
  localparam [19:0] U = 20'h0_8000;
endpackage
module top (input logic [19:0] a, output logic y);
  assign y = a inside {p::U};
endmodule
