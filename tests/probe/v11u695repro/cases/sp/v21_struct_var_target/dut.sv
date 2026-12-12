module top (output logic [5:0] o);
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  ctrl_t [1:0] m;
  always_comb begin
    m = '{default: D};
  end
  assign o = m;
endmodule
