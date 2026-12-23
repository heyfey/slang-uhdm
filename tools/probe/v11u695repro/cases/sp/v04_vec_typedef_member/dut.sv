module top (output logic [2:0] o);
  typedef logic [1:0] w_t;
  typedef struct packed {
    logic a;
    w_t b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  ctrl_t m [2];
  always_comb begin
    m = '{default: D};
  end
  assign o = m[1];
endmodule
