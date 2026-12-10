package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
endpackage
module top(output logic [31:0] o);
  import p::*;
  if (P.a == 32'd5) begin : g
    assign o = 32'd1;
  end
endmodule
