package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
endpackage
module m import p::*; #(parameter logic Bank = 0) (output logic [1:0] q);
  for (genvar k = 0; k < 2; k++) begin : g
    localparam pa_t C = '{sel: 2'd1, addr: {Bank, 3'(k)}};
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
