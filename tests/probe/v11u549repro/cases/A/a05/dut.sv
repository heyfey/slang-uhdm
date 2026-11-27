// unpacked array element Lhs, constant index
module dut(input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] m [2];
    m[0] = '1;
    m[1] = i;
    return m[0] & m[1];
  endfunction
  assign y = f(s);
endmodule
