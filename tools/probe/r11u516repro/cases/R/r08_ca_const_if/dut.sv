module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    if (m[0]) return m;
    else return '0;
  endfunction
  assign y = f(8'h2);
endmodule
