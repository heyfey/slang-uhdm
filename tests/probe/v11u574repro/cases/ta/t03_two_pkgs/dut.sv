package a_pkg;
  typedef enum logic [1:0] {X0 = 0, X1 = 1} x_e;
  function automatic int f(x_e v);
    return int'(v);
  endfunction
endpackage
package b_pkg;
  typedef enum logic [1:0] {Y0 = 0, Y1 = 1} y_e;
endpackage
module dut #(parameter a_pkg::x_e P = a_pkg::X1, parameter b_pkg::y_e Q = b_pkg::Y0) (output logic [3:0] o);
  assign o = 4'd1;
endmodule
