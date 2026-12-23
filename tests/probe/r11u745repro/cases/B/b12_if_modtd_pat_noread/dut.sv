module m (output logic [1:0] q);
  typedef struct packed { logic [1:0] sel; logic [2:0] addr; } pa_t;
  if (1) begin : g
    localparam pa_t C = '{sel: 2'd1, addr: 3'd2};
    assign q = C.sel;
  end
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
