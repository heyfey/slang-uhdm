package p;
  typedef logic [7:0] data_t;
  typedef bit [7:0] b_t;
  typedef logic signed [3:0] s_t;
endpackage
module child #(parameter int N = 2) (input p::data_t [N-1:0] d, output logic [7:0] y);
  assign y = d[0];
endmodule
module top (input logic [15:0] x, output logic [7:0] y0, y1, y2);
  child u0 (.d(x), .y(y0));
  child #(.N(3)) u1 (.d({x, 8'h0}), .y(y1));
  for (genvar i = 0; i < 2; i++) begin : g
    child c (.d(x), .y());
  end
  assign y2 = 0;
endmodule
