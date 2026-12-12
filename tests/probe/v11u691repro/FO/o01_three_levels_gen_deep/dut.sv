module cellx #(parameter int unsigned N = 4, parameter int unsigned K = 3) (input logic [N-1:0] i, output logic [N-1:0] q);
  typedef logic sel_t [N];
  sel_t Sel;
  assign Sel = pick(K);
  assign q = i;
  function automatic sel_t pick(input int unsigned k);
    sel_t r;
    for (int unsigned j = 0; j < N; j++) r[j] = ((j + k) % 3) != 0;
    return r;
  endfunction
endmodule
module l2 (input logic [3:0] i, output logic [3:0] q, output logic [3:0] q2);
  if (1) begin : gi
    cellx #(.K(5)) c (.i(i), .q(q));
  end
  cellx e (.i(i), .q(q2));
endmodule
module l1 (input logic [3:0] i, output logic [3:0] q, output logic [3:0] q2);
  l2 b (.i(i), .q(q), .q2(q2));
endmodule
module top (input logic [3:0] i, output logic [3:0] q0, q1, q2);
  l1 a (.i(i), .q(q0), .q2(q1));
  cellx d (.i(i), .q(q2));
endmodule
