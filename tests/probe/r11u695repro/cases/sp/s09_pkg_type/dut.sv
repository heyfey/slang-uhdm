package p;
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
endpackage
module top(output logic [2:0] o);
  localparam p::ctrl_t D = '0;
  p::ctrl_t m [2];
  always_comb begin
    m = '{default: D};
  end
  assign o = m[1];
endmodule
