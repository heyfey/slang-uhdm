package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
endpackage
module m import p::*; (output logic [1:0] q, output logic [5:0] r);
  if (1) begin : g
    localparam pa_t C = '{sel: 2'd2, addr: 4'd3};
    assign q = C.sel;
    assign r = C;
  end
endmodule
module top(output logic [1:0] q, output logic [5:0] r);
  m u(.q(q), .r(r));
endmodule
