interface ifc;
  logic [3:0] d;
  function automatic logic [3:0] g(input logic [3:0] x);
    return d ^ x;
  endfunction
  modport mp(import g, input d);
endinterface
module top(input logic [3:0] i, output logic [3:0] o);
  ifc a[2]();
  initial begin
    o = a[1].g(i);
  end
endmodule
