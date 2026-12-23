module leaf(output logic [2:0] o);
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
module top(output logic [2:0] o);
  logic [2:0] o1;
  leaf u (o);
  leaf v (o1);
endmodule
