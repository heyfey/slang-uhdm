module top(input logic [3:0] a, output logic [3:0] o, output logic [3:0] p);
  function automatic logic [3:0] f(input logic [3:0] v);
    var [3:0] t;
    var u = 1'b1;
    t = v;
    return t + u;
  endfunction
  function logic [3:0] g(input logic [3:0] v);
    var [3:0] t;
    t = v;
    g = t;
  endfunction
  task automatic k(input logic [3:0] v, output logic [3:0] r);
    var [3:0] t;
    t = v;
    r = t;
  endtask
  assign o = f(a) ^ g(a);
  always_comb k(a, p);
endmodule
