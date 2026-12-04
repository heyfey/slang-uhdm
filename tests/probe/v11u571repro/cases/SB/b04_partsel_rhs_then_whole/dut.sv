module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] v);
    logic [7:0] be;
    be = '0;
    be[3:0] = v[3:0];
    be = 8'd3;
    return be;
  endfunction
  assign y = f(s);
endmodule
