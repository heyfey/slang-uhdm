module dut (input logic [5:0] s, output logic [5:0] w);
  function automatic logic [3:-2] f(input logic [3:-2] x);
    logic [3:-2] t;
    t = x;
    return t;
  endfunction
  assign w = f(s);
endmodule
