package p;
  function automatic int f(int k, logic [3:0] v, bit b);
    int acc;
    byte unsigned c;
    logic [7:0] w;
    string s;
    acc = k;
    c = 8'd1;
    w = {4'b0, v};
    s = "x";
    if (b) acc = acc + int'(w) + int'(c);
    return acc;
  endfunction
  task automatic t(input int k, output shortint o);
    longint l;
    l = k;
    o = shortint'(l);
  endtask
  function automatic logic g(time tm, real rr);
    integer i;
    i = 0;
    return tm > 0 && rr > 0.0 && i == 0;
  endfunction
endpackage
package q;
  import p::*;
  localparam int A = f(1, 4'd2, 1'b1);
endpackage
package r;
  import q::*;
  import p::f;
  function automatic int h(int k);
    return f(k, 4'd1, 1'b0);
  endfunction
endpackage
module top(input logic [3:0] a, output logic [31:0] o);
  import r::*;
  import q::*;
  assign o = h(int'(a)) + A;
endmodule
