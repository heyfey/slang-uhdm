module m(input logic [7:0] a, output logic signed [31:0] o);
  assign o = f(a);
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
endmodule
module dut(input logic [7:0] a, output logic signed [31:0] o, output logic [31:0] p);
  m u0(.a(a), .o(o));
  m u1(.a(a), .o());
  assign p = 0;
endmodule
