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
module top (input logic [7:0] i, output logic [7:0] q0, output logic [3:0] q1);
  if (1) begin : gi
    cellx #(.K(1)) ua [2] (.i(i), .q(q0));
  end
  cellx d (.i(i[3:0]), .q(q1));
endmodule
