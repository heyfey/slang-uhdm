module top (output logic [2:0] o);
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  typedef ctrl_t c2_t;
  localparam ctrl_t D = '0;
  c2_t m [2];
  always_comb begin
    m = '{default: D};
  end
  assign o = m[1];
endmodule
