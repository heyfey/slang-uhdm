package p;
typedef logic [3:0] t;
endpackage
module top(output logic [15:0] o);
  if (1) begin : g
    typedef struct packed { p::t [3:0] m; } s_t;
    s_t s;
    assign o = s;
  end

endmodule
