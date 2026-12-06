package p;
  function automatic logic [7:0] f(logic [3:0] x, logic [3:0] y);
    f = {x, y};
  endfunction
endpackage
module dut(output logic [3:0] o);
  localparam logic [7:0] C = p::f(5, 3);
  assign o = 0;
endmodule
