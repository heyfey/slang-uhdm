interface ifc;
  logic [3:0] d;
  function automatic logic [3:0] g(input logic [3:0] x);
    return d ^ x;
  endfunction
  modport mp(import g, input d);
endinterface
module top(input logic [3:0] i, output logic [3:0] o);
  ifc a[2]();
  if (1) begin : gb
    localparam int K = 1;
    assign o = a[K].g(i);
  end
endmodule
