module m #(parameter int A = 1) (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  assign o = f(A);
endmodule
module top (output logic [31:0] o, output logic [31:0] q);
  m #(.A(1)) u1 (.o(o));
  m #(.A(4)) u2 (.o(q));
endmodule
