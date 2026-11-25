package sp;
  parameter logic [2:0] A = 3'b001;
endpackage
package kp;
  function automatic logic [2:0] f(logic [2:0] s);
    if (s == sp::A) f = 3'h1;
    else f = 3'h7;
  endfunction
endpackage
module dut (input logic [2:0] s, output logic [2:0] o);
  always_comb o = kp::f(s);
endmodule
