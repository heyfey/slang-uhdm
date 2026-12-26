// casts and system functions whose result has a type of its own: in a
// parameter, a localparam, a continuous assignment and a procedural one
module top #(parameter int W = 5, parameter real R = 2.5)
            (input logic [7:0] a, input logic signed [3:0] b,
             output logic [7:0] o1, output int o2, output logic o3,
             output logic [3:0] o4, output int o5);
  typedef logic [3:0] nib_t;
  localparam int C_INT = int'(R);
  localparam C_W = W'(3);
  localparam nib_t C_NIB = nib_t'(W);
  localparam C_SGN = signed'(4'hf);
  localparam C_UNK = $isunknown(4'b1x00);
  localparam C_UNB = $isunbounded(W);
  localparam C_BITS = $bits(nib_t);
  localparam C_LOG = $clog2(W);
  assign o1 = 8'(b);
  assign o2 = int'(a) + C_INT;
  assign o3 = $isunknown(a);
  assign o4 = nib_t'(a);
  always_comb o5 = $signed(b) + $unsigned(a[3:0]) + $bits(a) + $clog2(W);
endmodule
