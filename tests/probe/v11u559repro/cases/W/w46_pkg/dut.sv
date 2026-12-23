// package function with a sel-of-sel write
package p;
  function automatic logic [3:0] f(input logic [1:0] a);
    logic [3:0] st[2];
    st[0] = 0;
    st[1] = 0;
    st[1][2] = 1'b1;
    f = st[1] ^ a;
  endfunction
endpackage
module top(output wire [3:0] out);
  assign out = p::f(2'd1);
endmodule
