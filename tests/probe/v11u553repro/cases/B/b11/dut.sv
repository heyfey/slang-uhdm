package pk;
  localparam int K = 1;
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d = g;
    d[K] = 1'b1;
    d[K+2] = 1'b0;
    return d;
  endfunction
endpackage
module dut (output logic [3:0] y);
  assign y = pk::f(4'b1000);
endmodule
