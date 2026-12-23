// pass 571 SW control: no select write.
module dut(input logic [2:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] be;
    be = '0;
    return be;
  endfunction
  assign y = f(a);
endmodule
