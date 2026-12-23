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
module sub(input logic [3:0] x, output logic [3:0] y);
  assign y = x;
endmodule
module top(input logic [3:0] i, output logic [3:0] o);
  ifc a[2]();
  sub u(.x(a[1].g(i)), .y(o));
endmodule
