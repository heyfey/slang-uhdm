module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] x);
    return const'(x) + 8'd1;
  endfunction
  assign y = f(a);
endmodule
