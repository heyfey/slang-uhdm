module dut(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [1:0] g(logic [1:0] v);
    logic [1:0] q;
    q = 2'b01;
    return q ^ v;
  endfunction
  function automatic logic [3:0] f(logic [3:0] x);
    logic [3:0] r;
    r = 4'd0;
    for (int i = 0; i < 2; i++)
      r = r ^ g(x[i*2+:2]);
    return r;
  endfunction
  assign y = f(a);
endmodule
