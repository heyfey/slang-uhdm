// '0 to a part-select after a whole write, function with runtime argument (2-D packed)
module dut(input logic [7:0] s, output logic [3:0][7:0] y);
  function automatic logic [3:0][7:0] f(input logic [7:0] i);
    logic [3:0][7:0] m;
    m[0] = i;
    m[3:1] = '0;
    return m;
  endfunction
  assign y = f(s);
endmodule
