module md (input logic [1:0] i, output logic o);
  function automatic logic g(pk::s_t   x);
    return x.a;
  endfunction
  assign o = g(i);
endmodule
