typedef bit [3:0] bn_t;
module top(input logic [3:0] d, output logic [15:0] o);
  bn_t [1:0] r [2];
  assign r[0] = {d, ~d};
  assign r[1] = {d ^ 4'h5, 4'h3};
  assign o = {r[0], r[1]};
endmodule
