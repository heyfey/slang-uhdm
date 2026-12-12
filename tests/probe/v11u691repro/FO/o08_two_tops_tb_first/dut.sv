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
module tb;
  logic [3:0] i, q;
  cellx v (.i(i), .q(q));
endmodule
module ta;
  logic [3:0] i, q;
  if (1) begin : g
    cellx #(.K(1)) u (.i(i), .q(q));
  end
endmodule
