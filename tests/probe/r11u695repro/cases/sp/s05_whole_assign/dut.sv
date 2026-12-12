module top(output logic [2:0] o);
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  ctrl_t m;
  always_comb begin
    m = D;
  end
  assign o = m;
endmodule
