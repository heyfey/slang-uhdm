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
  localparam int K = 2;
  assign o = a[K-1].g(i);
endmodule
