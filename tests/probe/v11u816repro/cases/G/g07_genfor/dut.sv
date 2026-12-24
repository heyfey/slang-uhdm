package p;
  typedef struct packed { logic [1:0] a; logic t; } st_t;
  localparam st_t D = '{a: 2'b10, t: 1'b1};
endpackage
module top(output logic [5:0] o);
  import p::*;
  for (genvar i = 0; i < 3; i++) begin : g
    st_t v [2];
    initial v = '{default: D};
  end
endmodule
