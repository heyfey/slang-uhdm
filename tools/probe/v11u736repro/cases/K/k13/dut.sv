package cfg;
  parameter int W = 4;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter bit [W-1:0] PR = 4'd5;
  parameter s_t M = '{a: PR, b: 4'd1};
endpackage
module sub import cfg::*; (output logic [7:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    localparam s_t L = '{a: PR, b: 4'(k)};
    if (k == 1) begin : h
      assign o = L ^ M;
    end
  end
endmodule
module top(output logic [7:0] o);
  sub u(.o(o));
endmodule
