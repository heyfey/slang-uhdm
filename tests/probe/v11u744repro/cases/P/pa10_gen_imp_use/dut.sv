package q;

  function int h(bit [31:0] a);
    bit [31:0] crc1;

    crc1 = a;
    h = crc1[7:0];
  endfunction
endpackage
package r;
  import q::*;
endpackage
module m;
  import r::*;
  int o;
endmodule
module top;
  for (genvar g = 0; g < 3; g++) begin : gb
    m u();
  end
endmodule
