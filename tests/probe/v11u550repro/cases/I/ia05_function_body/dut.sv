// v11u550 I/ia05_function_body
module dut(input logic [7:0] s, output logic [7:0] o);
  function automatic logic [7:0] f(input logic [7:0] x);
    logic [7:0] r;
    r = '0;
    r[x[1 +: 3]] = 1'b1;
    return r;
  endfunction
  assign o = f(s);
endmodule
