package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
endpackage
module m import p::*; #(parameter logic [1:0] S = 1) (output logic [1:0] q);
  if (1) begin : g
    localparam pa_t C = '{S, 4'd3};
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
