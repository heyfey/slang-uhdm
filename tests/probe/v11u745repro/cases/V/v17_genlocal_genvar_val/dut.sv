package p;
  typedef struct packed { logic [1:0] kind; logic [3:0] v; } s_t;
  parameter s_t Tab [3] = '{'{kind: 2'd1, v: 4'd2}, '{kind: 2'd2, v: 4'd5}, '{kind: 2'd1, v: 4'd7}};
endpackage
module leaf import p::*; #(parameter int Off = 0) (output logic [2:0] q);
  for (genvar k = 0; k < 3; k++) begin : g
    localparam s_t C = '{kind: 2'd1, v: 4'(k + Off)};
    if (C == Tab[0]) begin : hit assign q[k] = 1'b1; end
    else begin : miss assign q[k] = 1'b0; end
  end
endmodule
module dut (output logic [2:0] q0, q1, q2);
  leaf u0 (.q(q0));
  leaf #(.Off(1)) u1 (.q(q1));
  leaf #(.Off(2)) u2 (.q(q2));
endmodule
