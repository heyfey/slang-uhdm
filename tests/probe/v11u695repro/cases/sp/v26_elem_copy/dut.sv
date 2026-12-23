module top(output logic [2:0] o);
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  ctrl_t m [2];
  ctrl_t n [2];
  always_comb begin
    m = '{default: D};
    n[0] = m[1];
  end
  assign o = n[0];
endmodule
