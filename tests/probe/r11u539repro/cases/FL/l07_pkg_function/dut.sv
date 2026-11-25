// a package function with an accumulating loop, called in a module cont_assign
package p;
  function automatic [31:0] f(input [3:0] n);
    f = 0;
    for (int k = 0; k < 3; k++) f = f + 32'd7;
  endfunction
endpackage
module dut (output [31:0] y);
  assign y = p::f(4'd2);
endmodule
