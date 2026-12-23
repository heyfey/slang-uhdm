module leaf (output logic [2:0] o);
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  ctrl_t m [2];
  always_comb begin
    m = '{default: D};
  end
  assign o = m[1];
endmodule
module top (output logic [2:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    leaf u (o[i]);
  end
endmodule
