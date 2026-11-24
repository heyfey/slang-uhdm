package pk; typedef bit [3:0] pbv_t; endpackage
module sub(output logic [15:0] a);
   typedef bit [3:0] bv_t; typedef bit b1_t; typedef bit signed [3:0] bs_t; typedef bit [1:0][3:0] b2_t; typedef bit [99:0] bw_t;
   localparam int P = 6;
   assign a = bv_t'(byte'(3));
endmodule
module top(output logic [15:0] a);
   sub u(.*);
endmodule
