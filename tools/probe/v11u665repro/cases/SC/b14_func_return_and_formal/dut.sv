module dut (output logic o);
  logic [7:0] a [4];
  function automatic logic f(input logic x [$high(a):0]);
    return x[0];
  endfunction
  logic d [$high(a):0];
  assign o = f(d);
endmodule
