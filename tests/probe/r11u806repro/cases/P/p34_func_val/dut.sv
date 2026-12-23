module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic f(input logic x);
    return ~x;
  endfunction
  assign y = '{7: f(a[0]), default: 1'b0};
endmodule
