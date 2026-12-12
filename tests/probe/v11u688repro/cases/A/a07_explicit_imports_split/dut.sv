package pp;
  localparam logic [7:0] T [2] = '{8'h98, 8'hf3};
endpackage
package fp;
  function automatic logic [7:0] f(logic [7:0] b, logic [7:0] m [2]);
    return b ^ m[0] ^ m[1];
  endfunction
endpackage
module dut (input logic [7:0] d, output logic [7:0] o);
  import pp::T;
  import fp::*;
  assign o = f(d, T);
endmodule
