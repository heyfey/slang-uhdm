module top(output logic [2:0] o);
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  ctrl_t m [2][2];
  always_comb begin
    m[0] = '{default: D};
    m[1] = '{default: D};
  end
  assign o = m[1][0];
endmodule
