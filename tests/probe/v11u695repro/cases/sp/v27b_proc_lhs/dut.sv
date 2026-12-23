module top(output logic [2:0] o);
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  ctrl_t m [2];
  ctrl_t q;
  always_comb begin
    m = '{default: D};
  end
  always_comb q = m[1];
  assign o = q;
endmodule
