package p1;
  function automatic logic [1:0] f(input logic [1:0] a);
    return a + 2'd1;
  endfunction
  parameter logic [3:0] X = {f(2'd1), 2'b01};
endpackage
module dut (output logic [3:0] o);
  assign o = p1::X;
endmodule
