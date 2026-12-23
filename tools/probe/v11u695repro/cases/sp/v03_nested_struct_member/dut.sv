module top (output logic [3:0] o);
  typedef struct packed {
    logic x;
    logic [1:0] y;
  } in_t;
  typedef struct packed {
    logic a;
    in_t b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  ctrl_t m [2];
  always_comb begin
    m = '{default: D};
  end
  assign o = m[1];
endmodule
