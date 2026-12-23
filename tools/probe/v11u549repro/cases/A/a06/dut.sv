// whole '1 after a runtime if (the run stopped at the condition)
module dut(input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b, c;
    c = '0;
    if (i[0]) c = 8'd3;
    b = '1;
    return b ^ c;
  endfunction
  assign y = f(s);
endmodule
