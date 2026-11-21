package sp;
  typedef struct { int unsigned cnt; logic [7:0] tag; } us_t;
  localparam us_t UQ = '{cnt: 12, tag: 8'h44};
endpackage
module top(output logic [7:0] y);
  assign y = sp::UQ.tag;
endmodule
