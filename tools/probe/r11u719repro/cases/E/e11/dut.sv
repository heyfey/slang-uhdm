package p;
  typedef logic [7:0] data_t;
  typedef bit [7:0] b_t;
  typedef logic signed [3:0] s_t;
endpackage
module top (input wire p::data_t [1:0] d, inout p::data_t [3:0] e);
endmodule
