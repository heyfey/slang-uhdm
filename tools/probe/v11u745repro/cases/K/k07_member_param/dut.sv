module leaf #(parameter int M = 2) (output logic [5:0] q);
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
  if (M > 1) begin : g
    localparam pa_t C = '{sel: 2'd1, addr: 4'(M)};
    assign q = C;
  end else begin : n
    assign q = '0;
  end
endmodule
module top (output logic [5:0] q0, q1);
  leaf u0 (.q(q0));
  leaf #(.M(3)) u1 (.q(q1));
endmodule
