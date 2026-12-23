module top(input logic [3:0] a, output logic [3:0] o);
  let inc(x) = x + 4'd1;
  function automatic logic [3:0] g(logic [3:0] v);
    return v;
  endfunction
  assign o = g(inc(a));
endmodule
