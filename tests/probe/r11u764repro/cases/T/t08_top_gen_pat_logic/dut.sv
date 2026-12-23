package pk;
  parameter int unsigned W = 32'd1;
  parameter int unsigned N = 2;
  typedef struct packed {
    logic [W-1:0] rsp;
  } s_t;
  parameter s_t D = '0;
endpackage
module top(
  input logic a,
  output logic [1:0][0:0] o
);
  if (1) begin : g
    assign o = '{default: 1'b0};
  end
endmodule
