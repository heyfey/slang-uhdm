// function returning a wide packed vector (not a struct)
package p;
  function automatic logic [99:0] mk(int unsigned a);
    mk = {a, 68'h5};
  endfunction
  localparam logic [99:0] V = mk(32'd3);
endpackage
module top(output logic [7:0] o);
  assign o = p::V[7:0];
endmodule
