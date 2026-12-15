package q;
  function int h(bit [31:0] a);
    bit [31:0] crc1;
    crc1 = a;
    h = crc1[7:0];
  endfunction
endpackage
package r;
  import q::*;
  function int g(int x); return h(x); endfunction
endpackage
module m;
  import r::*;
  int o;
  initial o = g(3);
endmodule
module top;
  m u1();
  m u2();
  m u3();
  for (genvar i = 0; i < 2; i++) begin : gb
    m ug();
  end
endmodule
