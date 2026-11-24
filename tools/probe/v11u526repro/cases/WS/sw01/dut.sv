// package functions returning vectors wider than 64 bits: concatenation, shift, loop
package pk;
  function automatic logic [99:0] mk(input int a);
    return {36'(a), 64'hDEAD_BEEF_0123_4567};
  endfunction
  function automatic logic [127:0] rep(input logic [7:0] b);
    logic [127:0] r;
    r = '0;
    for (int i = 0; i < 16; i++) r = (r << 8) | 128'(b);
    return r;
  endfunction
  function automatic logic [64:0] one65();
    return 65'h1_0000_0000_0000_0000;
  endfunction
  localparam logic [99:0] K = mk(5);
  localparam logic [127:0] R = rep(8'hA5);
  localparam logic [64:0] O = one65();
endpackage
module top(output logic [99:0] y, output logic [127:0] z, output logic [64:0] w);
  assign y = pk::K;
  assign z = pk::R;
  assign w = pk::O;
endmodule
