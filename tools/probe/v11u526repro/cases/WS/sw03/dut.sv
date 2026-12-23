// self bit write of a wide vector result, and a name that only looks like a self write
package pk;
  function automatic logic [79:0] bset(input int n);
    bset = '0;
    bset[n] = 1'b1;
  endfunction
  function automatic logic [79:0] notself(input logic [79:0] notself_in);
    logic [79:0] notself_x;
    notself_x = notself_in ^ 80'h1;
    return notself_x;
  endfunction
  localparam logic [79:0] B = bset(70);
  localparam logic [79:0] N = notself(80'hF0);
endpackage
module top(output logic [79:0] y, output logic [79:0] z);
  assign y = pk::B;
  assign z = pk::N;
endmodule
