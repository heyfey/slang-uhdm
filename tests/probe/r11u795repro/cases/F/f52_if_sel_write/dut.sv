module top(output logic [3:0] o);
  function automatic logic [3:0] f(logic [3:0] g, logic s);
    logic [3:0] d;
    d = g;
    if (s)
      d[3] = 1'b0;
    return d;
  endfunction
  assign o = f(4'b1000, 1'b1);
endmodule
