module top (output logic [2:0] o);
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  localparam bit EN = 1;
  ctrl_t m [2];
  if (EN) begin : g
    always_comb m = '{default: D};
  end
  assign o = m[1];
endmodule
