package p;
  typedef struct packed { logic [1:0] a; logic t; logic [1:0] b; } t;
  localparam t D = '{a: 2'b10, t: 1'b1, b: 2'b01};
endpackage
module top(input logic [1:0] v, output logic [9:0] o);
  p::t vec [2];
  always_comb begin
    vec = '{default: p::D};
    vec[1].a = v;
  end
  assign o = {vec[1], vec[0]};
endmodule
