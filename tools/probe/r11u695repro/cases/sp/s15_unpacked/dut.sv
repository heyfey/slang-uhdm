module top(output logic [2:0] o);
  typedef struct {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  localparam ctrl_t D = '{a: 1'b0, b: 2'b0};
  ctrl_t m [2];
  always_comb begin
    m = '{default: D};
  end
  assign o = m[1].b;
endmodule
