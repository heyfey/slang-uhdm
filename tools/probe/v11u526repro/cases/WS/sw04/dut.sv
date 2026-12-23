// signed wide result, a wide call imported into a module, a call over a parameter
package pk;
  localparam int N = 3;
  function automatic logic signed [71:0] neg(input int a);
    return -72'(a);
  endfunction
  function automatic logic [95:0] scale(input int a);
    return 96'(a) << 64;
  endfunction
  localparam logic signed [71:0] G = neg(2);
  localparam logic [95:0] S = scale(N);
endpackage
module top import pk::*; (output logic [71:0] y, output logic [95:0] z);
  assign y = G;
  assign z = S;
endmodule
