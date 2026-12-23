module m #(parameter int Q = 6)(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(Q);
endmodule
module top(output logic [31:0] t);
  localparam int T = 6;
  m #(.Q(T)) u(.o(t));
endmodule
