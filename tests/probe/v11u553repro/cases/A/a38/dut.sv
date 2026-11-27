// select-built value from a class-free package function used in two modules
package q;
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d[3:1] = g[2:0];
    d[0] = g[3];
    return d;
  endfunction
endpackage
module m2 (output logic [3:0] o);
  assign o = q::f(4'b1001);
endmodule
module dut (output logic [3:0] y, output logic [3:0] z);
  assign y = q::f(4'b0110);
  m2 u (.o(z));
endmodule
