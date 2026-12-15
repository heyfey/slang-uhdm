package p;
  parameter int PW = 3;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
endpackage
module m import p::*; #(parameter logic Bank = 0, parameter logic [1:0] S = 0) (output logic [1:0] q);
  for (genvar k = 0; k < 2; k++) begin : g
    localparam logic [PW-1:0] K = 2;
    localparam pa_t C = '{sel: S, addr: {Bank, PW'(K)}};
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m #(.Bank(1), .S(2)) u(.q(q));
endmodule
