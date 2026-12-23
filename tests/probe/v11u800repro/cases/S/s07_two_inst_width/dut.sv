module m #(parameter int W = 32) (input logic [7:0] a, output logic [W-1:0] o);
  assign o = f(a);
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
endmodule
module dut(input logic [7:0] a, output logic [31:0] o, output logic [15:0] p);
  m u0(.a(a), .o(o));
  m #(.W(16)) u1(.a(a), .o(p));
endmodule
