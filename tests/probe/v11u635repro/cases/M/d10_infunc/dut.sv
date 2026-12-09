interface ifc;
  logic [3:0] d;
  function automatic logic [3:0] g(input logic [3:0] x);
    return d ^ x;
  endfunction
  function automatic logic [3:0] h();
    return d;
  endfunction
  task automatic tk(input logic [3:0] x);
    d = x;
  endtask
endinterface
module top(input logic [3:0] i, output logic [3:0] o);
  ifc a[2]();
  function automatic logic [3:0] f(input logic [3:0] x);
    return a[1].g(x);
  endfunction
  assign o = f(i);
endmodule
