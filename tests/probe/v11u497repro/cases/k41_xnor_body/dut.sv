module dut(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] g(logic [3:0] v);
    logic [3:0] q;
    q = 4'b0101;
    return q;
  endfunction
  function automatic logic [3:0] f(logic [3:0] x);
    logic [3:0] r;
    r = 4'd1;
    r = r ~^ g(x);
    return r;
  endfunction
  assign y = f(a);
endmodule
