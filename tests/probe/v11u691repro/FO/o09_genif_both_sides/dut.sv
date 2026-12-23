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
module top (input logic [3:0] i, output logic [3:0] q0, q1, q2);
  if (1) begin : ga
    cellx #(.K(1)) u (.i(i), .q(q0));
  end
  cellx d (.i(i), .q(q1));
  if (1) begin : gb
    cellx #(.K(2)) w (.i(i), .q(q2));
  end
endmodule
