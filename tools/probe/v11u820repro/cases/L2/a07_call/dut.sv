module top (output logic [31:0] o);
  function automatic integer g(integer x); return x; endfunction
  function automatic integer f(integer v);
    return (v == 1) ? g(3) : 2;
  endfunction
  assign o = f(1);
endmodule
