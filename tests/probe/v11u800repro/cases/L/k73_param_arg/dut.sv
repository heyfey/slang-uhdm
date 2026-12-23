module m(input logic [7:0] a, output logic [31:0] o);
  localparam logic [7:0] P = 3;
  assign o = f(P);
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
endmodule
module dut(input logic [7:0] a, output logic [31:0] o);
  m u0(.a(a), .o(o));
endmodule
