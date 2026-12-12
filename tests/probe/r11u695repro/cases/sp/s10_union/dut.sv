module top(output logic [2:0] o);
  typedef union packed {
    logic [2:0] a;
    logic [2:0] b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  ctrl_t m [2];
  always_comb begin
    m = '{default: D};
  end
  assign o = m[1];
endmodule
