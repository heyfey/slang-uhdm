module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] v);
    logic [7:0] be, r;
    be = '0;
    r = 8'h0f;
    be[0] = v[0];
    r = be;
    return 8'd5;
  endfunction
  assign y = f(s);
endmodule
