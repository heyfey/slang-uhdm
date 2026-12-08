module top(input logic [1:0] i, output logic [3:0] o);
  localparam logic [3:0] V = 4'd6;
  logic [3:0] ap[4];
  always_comb ap = '{default: V};
  assign o = ap[i];
endmodule
