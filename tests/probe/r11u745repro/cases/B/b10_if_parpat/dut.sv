package p;
  parameter int PW = 3;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
endpackage
module m import p::*; #(parameter logic Bank = 0, parameter logic [1:0] S = 0) (output logic [1:0] q);
  if (1) begin : g
    localparam logic [PW-1:0] K = 2;
    localparam pa_t C = '{sel: S, addr: {Bank, PW'(K)}};
    assign q = C.sel;
  end
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
