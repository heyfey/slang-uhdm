package p;
  typedef struct {
    logic [3:0] m[2];
    logic b;
  } t_t;
  localparam t_t K = '{m: '{4'h3, 4'h4}, b: 1'b0};
endpackage
module leaf #(parameter p::t_t C = p::K) (input logic [3:0] d, output logic [3:0] q);
  assign q = d ^ C.m[1];
endmodule
module top (input logic [3:0] d, output logic [3:0] q0, output logic [3:0] q1);
  localparam p::t_t L = '{m: '{4'h5, 4'h6}, b: 1'b1};
  leaf u0 (.d(d), .q(q0));
  leaf #(.C(L)) u1 (.d(d), .q(q1));
endmodule
