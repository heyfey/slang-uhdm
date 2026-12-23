package p;
  localparam [16:0] MAP = 5;
endpackage
module top();
  parameter D = p::MAP;
endmodule
