// the enum typedef in a package, the function in the module, bound from a package constant
package pk;
  localparam int W = 5;
  typedef enum logic [2:0] { Z0, Z1, Z2 } z_t;
endpackage
module dut import pk::*; (input logic [W-1:0][2:0] a, output logic [W-1:0][2:0] o);
  function automatic z_t [W-1:0] f(z_t [W-1:0] in);
    z_t [W-1:0] r;
    r = in;
    return r;
  endfunction
  assign o = f(a);
endmodule
