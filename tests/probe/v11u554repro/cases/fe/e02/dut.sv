// a package function with a packed enum array ranged by a package parameter
package pk;
  localparam int NN = 4;
  typedef enum logic [1:0] { A0, A1, A2, A3 } e_t;
  function automatic e_t [NN-1:0] rev(e_t [NN-1:0] in);
    e_t [NN-1:0] r;
    for (int i = 0; i < NN; i++) r[i] = in[NN-1-i];
    return r;
  endfunction
endpackage
module dut (input logic [7:0] a, output logic [7:0] o);
  assign o = pk::rev(pk::e_t'(a));
endmodule
