package p;
  function automatic int f(input int x);
    return x * 3;
  endfunction
  localparam int P = f(2);
endpackage
module dut(output logic [7:0] y);
  assign y = p::P;
endmodule
