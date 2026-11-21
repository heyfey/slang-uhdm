package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
  function automatic logic [3:0] f(logic [3:0] a);
    return a ^ X;
  endfunction
endpackage
module dut (input logic [3:0] i, output logic [3:0] o);
  assign o = p1::f(i);
endmodule
