module m #(parameter int K = 1) (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  assign o = f(1);
endmodule
module top (output logic [31:0] o1, o2);
  m #(1) a (o1);
  m #(2) b (o2);
endmodule
