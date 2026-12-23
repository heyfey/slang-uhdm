module m(input logic [7:0] a, output logic [31:0] o);
  localparam logic [7:0] Z = 0;
  localparam logic [7:0] N = 5;
  assign o = f(a);
  localparam int P = f(0);
  logic [31:0] q;
  assign q = P;
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
endmodule
module dut(input logic [7:0] a, output logic [31:0] o);
  m u0(.a(a), .o(o));
endmodule
