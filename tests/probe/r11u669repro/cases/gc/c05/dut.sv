// package function two callers
package pk;
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 4'd1;
  endfunction
endpackage
module child(input logic [3:0] a, output logic [3:0] y);
  assign y = pk::inc(a);
endmodule
module top(input logic [3:0] a, output logic [3:0] y, output logic [3:0] z);
  import pk::*;
  child c(.a(a), .y(y));
  assign z = inc(a);
endmodule
