package p;
  parameter integer Q = 007;
endpackage
module top;
  for (genvar g = 0; g < 2; g++) begin : gl
    localparam integer G = 007;
  end
  localparam integer R = p::Q;
endmodule
